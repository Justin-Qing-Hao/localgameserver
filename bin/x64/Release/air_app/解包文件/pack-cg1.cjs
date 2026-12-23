// Node.js 18+，只替换明确选定的整张表。未选中的压缩块、文件头和表顺序保持原样。
'use strict';
const fs = require('node:fs');
const path = require('node:path');
const zlib = require('node:zlib');
const { isDeepStrictEqual: equal, TextDecoder } = require('node:util');
const { randomUUID } = require('node:crypto');
const { LZMA } = require('./cg1-lib/lzma-c.cjs');
const encode = require('./cg1-lib/amf3-write.cjs');
const { blocks, check, currentSource, decodeTable, maxBlock, record, serialize } = require('./unpack-cg1.cjs');

const utf8 = new TextDecoder('utf-8', { fatal: true });
const kind = x => Array.isArray(x) ? 'array' : record(x) ? 'object' : typeof x;
const keyOf = file => path.basename(file).replace(/\.json$/i, '').toLowerCase();

function readJSON(file) {
    check(fs.statSync(file).size <= maxBlock, '单个 JSON 文件不能超过 64 MiB');
    const text = utf8.decode(fs.readFileSync(file));
    const rows = JSON.parse(text);
    // JSON.parse 会悄悄保留最后一个同名字段。语法通过后再检查每个对象中的键。
    const stack = [];
    for (const match of text.matchAll(/"(?:\\.|[^"\\])*"\s*:?|[{}]/g)) {
        const token = match[0];
        if (token === '{') stack.push(new Set());
        else if (token === '}') stack.pop();
        else if (token.endsWith(':')) {
            const key = JSON.parse(token.slice(0, -1)), keys = stack.at(-1);
            check(!keys.has(key), '重复的记录或字段名 ' + key);
            keys.add(key);
        }
    }
    return rows;
}

// 每级有一个升级消耗，0 级至满级各有一个属性倍率。防止游戏卡在最后一级或战力清零。
function checkFashion(rows) {
    const row = rows?.[1], max = Number(row?.extractLevMax);
    check(Number.isSafeInteger(max) && max > 0, 'extractLevMax 必须是正整数');
    for (const key of ['extractExp', 'basicAtt', 'suitAtt']) {
        const values = String(row[key] ?? '').split(';');
        const cost = key === 'extractExp', count = cost ? max : max + 1;
        check(values.length === count, key + ' 需要 ' + count + ' 项，实际 ' + values.length + ' 项');
        values.forEach((s, i) => {
            const n = Number(s);
            check(s.trim() && (cost ? /^\d+$/.test(s) && n > 0 && n <= 2147483647 :
                Number.isFinite(n) && n >= 0), key + ' 第 ' + (i + 1) + ' 项无效');
        });
    }
}

// 解包时 JSON 用父节点编号代替循环引用。反向构建时仅沿真实 children 链恢复。
function restoreParents(node, parent = null) {
    if (Array.isArray(node)) {
        for (const child of node) restoreParents(child, parent);
    } else if (record(node)) {
        if (Object.hasOwn(node, 'parent') && Number.isInteger(node.parent)) {
            check(parent && node.parent === parent.id, 'MAi 中节点 ' + node.id + ' 的 parent 与父节点不一致');
            node.parent = parent;
        }
        for (const [k, value] of Object.entries(node)) {
            if (k !== 'parent') restoreParents(value, k === 'children' ? node : null);
        }
    }
}

function asJSON(name, file) {
    return JSON.parse(serialize(name, decodeTable(file)));
}

function replace(entry, rows) {
    const { name, file } = entry;
    const original = asJSON(name, file);
    check(kind(rows) === kind(original), '根类型必须与原表相同，需 ' + kind(original));
    if (equal(rows, original)) return null;
    if (name === 'FashionExtract') checkFashion(rows);
    let data;
    if (file.ver === 2) {
        const input = rows === null ? null : structuredClone(rows);
        if (name === 'MAi') restoreParents(input);
        // 模式 4 与 AIR 一样使用 1 MiB 字典，保留带解压长度的 LZMA-Alone 头。
        data = Buffer.from(LZMA.compress(encode(input, maxBlock), 4));
    } else {
        data = zlib.deflateSync(Buffer.from(JSON.stringify(rows)));
    }
    const raw = encode({ ...file, data }, maxBlock);
    return encode(zlib.deflateRawSync(raw), maxBlock);
}

function build(bytes, inputs) {
    const result = [], changed = new Map(), missing = new Set(inputs.keys());
    let offset = 0;
    for (const entry of blocks(bytes)) {
        const { name, start, end } = entry, key = name.toLowerCase();
        if (!missing.delete(key)) continue;
        try {
            const rows = readJSON(inputs.get(key));
            const next = replace(entry, rows);
            if (next) {
                result.push(bytes.subarray(offset, start), next);
                offset = end;
                changed.set(name, rows);
            }
            console.log(next ? '替换' : '相同，跳过', name, '←', inputs.get(key));
        } catch (error) {
            throw new Error(name + ' 回写失败，' + error.message);
        }
    }
    check(!missing.size, 'CG1 中没有这些表，' + [...missing].join(', '));
    result.push(bytes.subarray(offset));
    return { bytes: Buffer.concat(result), changed };
}

function verify(source, output, changed) {
    const before = [...blocks(source)], after = [...blocks(output)];
    check(before.length === after.length && source.subarray(0,before[0].start).equals(output.subarray(0,after[0].start)),
        '文件头或表数量改变');
    let matched = 0;
    for (const [i, a] of before.entries()) {
        const b = after[i];
        check(a.name === b.name, '表顺序改变');
        if (changed.has(a.name)) {
            check(equal({ ...a.file, data:null }, { ...b.file, data:null }), a.name + ' 元数据不一致');
            check(equal(asJSON(b.name, b.file), changed.get(a.name)), a.name + ' 解包回读结果与输入 JSON 不一致');
            matched++;
        } else {
            check(source.subarray(a.start, a.end).equals(output.subarray(b.start, b.end)), a.name + ' 原始块发生变化');
        }
    }
    check(matched === changed.size, '回读表数不一致');
    return before.length;
}

function publish(source, out, inputs) {
    const old = fs.readFileSync(source);
    const { bytes, changed } = build(old, inputs);
    if (!changed.size && !out) return console.log('选中的表均未改变，不写入，也不生成备份。');
    const dest = out || source;
    const tmp = path.join(path.dirname(dest), '.cg1-' + randomUUID() + '.tmp');
    let backup;
    try {
        fs.writeFileSync(tmp, bytes, { flag:'wx' });
        const count = verify(old, fs.readFileSync(tmp), changed);
        console.log('回读通过，已修改 ' + changed.size + ' 张，其余 ' + (count - changed.size) + ' 张原始块一致。');
        if (out) {
            fs.copyFileSync(tmp, out, fs.constants.COPYFILE_EXCL);
        } else {
            const dir = path.join(path.dirname(source), '回写备份');
            fs.mkdirSync(dir, { recursive:true });
            backup = path.join(dir, path.basename(source) + '.' + new Date().toISOString().replace(/[:.]/g,'-') + '.bak');
            fs.copyFileSync(source, backup, fs.constants.COPYFILE_EXCL);
            check(fs.readFileSync(backup).equals(old) && fs.readFileSync(source).equals(old), '原文件已变化，请重新执行');
            console.log('原文件备份', backup);
            fs.renameSync(tmp, source);
        }
        check(fs.readFileSync(dest).equals(bytes), '输出文件校验失败' + (backup ? '，原文件备份在 ' + backup : ''));
        console.log('完成', dest);
    } finally {
        fs.rmSync(tmp, {force:true});
    }
}

// 双击入口只挑文件。用户输入的路径均作为文件名处理，不拼接进 PowerShell 命令。
function pickFiles() {
    const { execFileSync } = require('node:child_process');
    const script = [
        'Add-Type -AssemblyName System.Windows.Forms',
        '[Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false)',
        '$dialog = New-Object System.Windows.Forms.OpenFileDialog',
        '$dialog.Title = "选择要写回的 JSON 表（可多选）"',
        '$dialog.Filter = "JSON (*.json)|*.json"',
        '$dialog.Multiselect = $true',
        '$dialog.InitialDirectory = (Get-Location).Path',
        'if ($dialog.ShowDialog() -eq "OK") { $dialog.FileNames }',
        '$dialog.Dispose()'
    ].join('; ');
    return execFileSync('powershell.exe', ['-NoProfile','-STA','-Command',script],
        { encoding:'utf8', cwd:__dirname, windowsHide:true }).split(/\r?\n/).filter(Boolean);
}

function options(args) {
    let source, out, inplace = false, interactive = false;
    const inputs = new Map();
    function add(input) {
        const name = keyOf(input);
        check(/\.json$/i.test(input) && /^[a-z0-9_-]+$/i.test(name), '请选择以表名命名的 JSON，收到 ' + input);
        check(!inputs.has(name), '不能重复指定同名表 ' + name);
        check(fs.statSync(input).isFile(), '不是文件 ' + input);
        inputs.set(name, input);
    }
    for (let i = 0; i < args.length; ++i) {
        const arg = args[i];
        if (arg === '--interactive') interactive = true;
        else if (arg === '--in-place') inplace = true;
        else if (arg === '--out') {
            check(!out && /\.swf$/i.test(args[i+1]), '--out 需要指定一个新 .swf 文件');
            out = path.resolve(args[++i]);
        } else if (/\.swf$/i.test(arg)) {
            check(!source, '请只指定一个 CG1 文件');
            source = path.resolve(arg);
        } else {
            check(!arg.startsWith('-'), '无法识别的参数 ' + arg);
            const input = path.resolve(arg);
            if (fs.statSync(input).isDirectory()) {
                const files = fs.readdirSync(input, { withFileTypes:true }).filter(f => f.isFile() && /\.json$/i.test(f.name));
                check(files.length > 0, '文件夹里没有 JSON，仅读取第一层');
                for (const file of files) add(path.join(input,file.name));
            } else add(input);
        }
    }
    check(!(out && inplace), '--out 与 --in-place 不能同时使用');
    check(interactive || out || inplace, '请指定 --out 新文件.swf 或 --in-place 备份后原地写入');
    check(!out || !fs.existsSync(out), '输出路径已存在，请换一个文件名');
    if (!inputs.size && interactive && process.platform === 'win32') {
        for (const file of pickFiles()) add(file);
        if (!inputs.size) return null;
    }
    check(inputs.size, '请选择至少一个 JSON 文件');
    source ??= currentSource();
    check(fs.lstatSync(source).isFile(), '请指定普通 CG1 文件');
    return { source, out, inputs, interactive };
}

async function run(args) {
    if (args.includes('--help')) {
        console.log('双击 回写CG1.cmd 选择 JSON，或把 JSON 和可选的 CG1 文件一起拖到脚本上。');
        console.log('node pack-cg1.cjs [cg1文件.swf] 表名.json [更多 JSON 或文件夹] --out 新文件.swf');
        console.log('node pack-cg1.cjs [cg1文件.swf] 表名.json --in-place');
        console.log('默认从同一客户端 assets/data 下最新资源清单定位 CG1。替换整张同名表，目录仅取第一层。');
        return;
    }
    const opt = options(args);
    if (!opt) return console.log('已取消。');
    const { source, out, inputs, interactive } = opt;
    console.log('目标 CG1', source);
    if (interactive) {
        for (const f of inputs.values()) console.log('  ', f);
        console.log('共 ' + inputs.size + ' 张表，将整表替换。请使用完整 JSON，先关闭游戏客户端。');
        console.log(out ? '另存到 ' + out : '原文件将备份到其旁边的“回写备份”目录。');
        const rl = require('node:readline/promises').createInterface({input:process.stdin, output:process.stdout});
        try {
            const answer = await rl.question('确认回写？输入 Y 继续，直接回车取消：');
            if (answer.trim().toUpperCase() !== 'Y') return console.log('已取消。');
        } finally { rl.close(); }
    }
    publish(source, out, inputs);
}

if (require.main === module) {
    run(process.argv.slice(2)).catch(err => {
        console.error('未完成回写，' + err.message);
        process.exitCode = 1;
    });
}
