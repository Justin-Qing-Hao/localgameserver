// Node.js 18+。cg1 虽以 .swf 结尾，内容是连续写入的 AMF3 对象。
'use strict';
const fs = require('node:fs');
const path = require('node:path');
const zlib = require('node:zlib');
const { isDeepStrictEqual } = require('node:util');
const { LZMA } = require('./cg1-lib/lzma-d.cjs');

const utf8 = new TextDecoder('utf-8', { fatal: true, ignoreBOM: true });
const maxBlock = 64 * 1024 * 1024;
const clientFolder = 'cg1_20261214_1_newConfig'; // 与 ConfigFiles.ClientFolder 一致

function check(ok, reason) {
    if (!ok) throw new Error(reason);
}

function record(value) {
    return value && typeof value === 'object' && !Array.isArray(value) && !Buffer.isBuffer(value);
}

// 仅实现配置使用的 AMF3 类型。每次 ByteArray.readObject 都独立建立引用表。
class Reader {
    constructor(bytes) {
        this.bytes = bytes;
        this.pos = 0;
    }

    take(length) {
        const start = this.pos;
        this.pos += length;
        check(this.pos <= this.bytes.length, '数据在偏移 ' + start + ' 处截断');
        return this.bytes.subarray(start, this.pos);
    }

    u29() {
        let n = 0;
        for (let i = 0; i < 3; i++) {
            const b = this.bytes.readUInt8(this.pos++);
            n = (n << 7) | (b & 127);
            if (b < 128) return n;
        }
        return (n << 8) | this.bytes.readUInt8(this.pos++);
    }

    ref(list, index) {
        check(index < list.length, 'AMF3 引用越界');
        return list[index];
    }

    string() {
        const tag = this.u29();
        if (!(tag & 1)) return this.ref(this.strings, tag >>> 1);
        if (tag === 1) return '';
        const s = utf8.decode(this.take(tag >>> 1));
        this.strings.push(s);
        return s;
    }

    value(depth = 0) {
        check(depth < 64, '超过服务端 JSON 深度上限');
        const type = this.bytes.readUInt8(this.pos++);
        switch (type) {
            case 0: return undefined;
            case 1: return null;
            case 2: return false;
            case 3: return true;
            case 4: return (this.u29() << 3) >> 3; // 有符号 29 位
            case 5: {
                const n = this.take(8).readDoubleBE();
                check(Number.isFinite(n), '非有限浮点数');
                return n;
            }
            case 6: return this.string();
            case 9: case 10: case 12: break;
            default: throw new Error('不支持的 AMF3 类型 ' + type + '，偏移 ' + (this.pos - 1));
        }

        const tag = this.u29();
        if (!(tag & 1)) return this.ref(this.objects, tag >>> 1);
        if (type === 12) {
            const data = this.take(tag >>> 1);
            this.objects.push(data);
            return data;
        }
        if (type === 9) {
            const items = [];
            this.objects.push(items);
            check(!this.string(), '无法无损保存关联数组');
            for (let i = 0; i < (tag >>> 1); i++) items.push(this.value(depth + 1));
            return items;
        }

        let trait;
        if (tag & 2) {
            check(!(tag & 4), '不支持外部序列化对象');
            this.string(); // 类名
            trait = { fields: [], dynamic: tag & 8 };
            for (let i = 0; i < (tag >>> 4); i++) trait.fields.push(this.string());
            this.traits.push(trait);
        } else {
            trait = this.ref(this.traits, tag >>> 2);
        }
        const obj = Object.create(null);
        this.objects.push(obj);
        for (const key of trait.fields) obj[key] = this.value(depth + 1);
        if (trait.dynamic) {
            for (let key; (key = this.string()); ) {
                check(!Object.hasOwn(obj, key), '重复键 ' + key);
                obj[key] = this.value(depth + 1);
            }
        }
        return obj;
    }

    read(last = true) {
        this.strings = [];
        this.traits = [];
        this.objects = [];
        const value = this.value();
        if (last) check(this.pos === this.bytes.length, '对象后有多余数据');
        return value;
    }
}

function decodeTable(file) {
    const bytes = file.data;
    check(Buffer.isBuffer(bytes), '缺少数据块');
    if (file.ver !== 2) {
        const data = zlib.inflateSync(bytes, { maxOutputLength: maxBlock });
        return JSON.parse(utf8.decode(data).replace(/^\uFEFF/, ''));
    }
    const size = Number(bytes.readBigUInt64LE(5));
    check(size > 0 && size <= maxBlock && bytes.readUInt32LE(1) <= maxBlock, 'LZMA 长度或字典异常');
    const data = Buffer.from(LZMA.decompress(bytes));
    check(size === data.length, 'LZMA 解压长度不匹配');
    return new Reader(data).read();
}

// 回写时只解码待修改的表，其他表直接按原始边界复制，连同文件头一起保留。
function* blocks(bytes) {
    const input = new Reader(bytes);
    const count = input.read(false)?.fn;
    check(Number.isInteger(count) && count > 0 && count <= 10000, '没有找到有效的 cg1 文件头');
    const names = new Set();
    for (let i = 1; i <= count; i++) {
        let name;
        try {
            const start = input.pos;
            const block = input.read(i === count);
            check(Buffer.isBuffer(block), '缺少 ByteArray');
            const file = new Reader(zlib.inflateRawSync(block, { maxOutputLength: maxBlock })).read();
            name = file.prefixName?.replace(/\.json$/i, '');
            check(name && /^[a-z0-9_-]+$/i.test(name) && !/^(con|prn|aux|nul|com\d|lpt\d)$/i.test(name), '非法表名');
            check(!names.has(name.toLowerCase()), '重复表名');
            names.add(name.toLowerCase());
            yield { name, file, start, end: input.pos };
        } catch (err) {
            throw new Error('第 ' + i + '/' + count + ' 张表 ' + (name || '') + ' 解析失败，' + err.message);
        }
    }
}

function* unpack(bytes) {
    for (const { name, file } of blocks(bytes)) {
        try { yield { name, rows: decodeTable(file) }; }
        catch (err) { throw new Error(name + ' 解析失败，' + err.message); }
    }
}

// MAi 的子节点引用父对象，JSON 不支持循环。保留 parent 字段及其父节点 ID。
// 使用多行格式，兼容 DungeonCatalog、DropCatalog 等逐行读取字段的旧代码。
function serialize(name, rows) {
    check(record(rows) || typeof rows === 'string' || Array.isArray(rows), name + ' 顶层类型异常');
    return JSON.stringify(rows, function (key, value) {
        if (name === 'MAi' && key === 'parent' && record(value)) {
            check(Number.isInteger(value.id) && value.children?.includes(this), 'MAi 父节点关系无效');
            return value.id;
        }
        return value;
    }, 2) + '\n';
}

function currentSource() {
    const data = path.resolve(__dirname, '../assets/data');
    const files = fs.readdirSync(data);
    const xml = files.filter(f => /^gameresources_\d+_\d+\.xml$/i.test(f))
        .sort((a, b) => b.localeCompare(a, 'en', { numeric: true }))[0];
    if (xml) {
        const text = fs.readFileSync(path.join(data, xml), 'utf8').replace(/<!--[\s\S]*?-->/g, '');
        const url = text.match(/<url>\s*assets\/data\/(cg1[\w-]*\.swf)\s*<\/url>/i);
        if (url) return path.join(data, url[1]);
    }
    const candidates = files.filter(f => /^cg1(?:_\d+_\d+(?:_local)?)?\.swf$/i.test(f));
    check(candidates.length === 1, '请拖入要解析的 cg1 文件');
    return path.join(data, candidates[0]);
}

function options(args) {
    let source, tables, config, out;
    for (let i = 0; i < args.length; i++) {
        const arg = args[i];
        if (['--tables', '--config', '--out'].includes(arg)) {
            const value = args[++i];
            check(value && !value.startsWith('--'), arg + ' 缺少参数');
            if (arg === '--config') config = path.resolve(value);
            if (arg === '--out') out = path.resolve(value);
            if (arg === '--tables') {
                tables = new Set(value.split(/[,，]/).map(n => n.trim().replace(/\.json$/i, '').toLowerCase()));
                check(!tables.has(''), '表名不能为空');
            }
        } else {
            check(!arg.startsWith('-') && !source, '参数无效，每次请指定一个 cg1 文件');
            source = path.resolve(arg);
        }
    }
    if (config) check(fs.statSync(config).isDirectory(), '--config 请指定现有服务端配置目录');
    config ??= path.resolve(__dirname, '../../config');
    source ??= currentSource();
    out ??= path.resolve(__dirname, '解包结果', path.basename(source));
    return { source, config, out, tables };
}

function writeTable(work, folder, relative, json) {
    const dest = path.join(work, folder, 'config', relative);
    fs.mkdirSync(path.dirname(dest), { recursive: true });
    fs.writeFileSync(dest, json, { flag: 'wx' });
}

// 客户端的同名表不能整表替换单机版定制数据，例如 Dungeon[1097].prevId。
// 只增加缺少的顶层记录。商城可能手动下架过商品，编号完全换代的表也需人工核对。
function mergeTable(work, config, relative, name, table, json) {
    const file = path.join(config, relative);
    let current;
    let status = '新增表';
    if (fs.existsSync(file)) {
        const text = fs.readFileSync(file, 'utf8').replace(/^\uFEFF/, '');
        try { current = JSON.parse(text); }
        catch {
            // 旧提取器遇到父子循环时会留下半张 MAi.json。
            if (name !== 'MAi') return ['原 JSON 无效', '跳过'];
            status = '原 JSON 无效';
        }
    }
    let action = '写入整表';
    if (current !== undefined) {
        if (isDeepStrictEqual(table, current)) return ['相同', '无需更新'];
        status = '不同';
        if (!record(table) || !record(current) || /^(Mall|Shop)$/i.test(name)) return [status, '保留原表'];
        const keys = Object.keys(table);
        const added = keys.filter(k => !Object.hasOwn(current, k));
        if (!added.length || added.length === keys.length) return [status, '保留原表'];
        // 保留原有行和字段，包括关卡前置、掉落倍率和道具的单机可用标记。
        const merged = Object.assign(Object.create(null), current);
        for (const key of added) merged[key] = table[key];
        json = JSON.stringify(merged, null, 2) + '\n';
        action = '新增 ' + added.length + ' 条';
    }
    writeTable(work, '单机合并', relative, json);
    return [status, action, true];
}

function run({ source, config, out, tables }) {
    const bytes = fs.readFileSync(source);
    console.log('读取', source);
    if (!fs.existsSync(config)) console.warn('未找到服务端 config，只生成客户端表目录。');
    // 每次使用新目录，失败时不留下可直接覆盖的半套配置，也不混入上一次的表。
    fs.mkdirSync(path.dirname(out), { recursive: true });
    const work = fs.mkdtempSync(path.join(path.dirname(out), '.cg1-'));
    const header = [
        '来源  ' + source, '比对  ' + config,
        '单机合并/config  关闭服务端并备份后，合并到本次比对的 config。不要删除未导出的文件。',
        '保留旧记录，只补新编号。跳过已有 Mall、Shop、无共同编号的表及已有非对象表。',
        '原始导出/config  全量解析结果，包含各读取位置的同名表。直接覆盖可能重置单机关卡、掉落和商城。',
        'MAi 的 parent 回指保存为父节点 ID。旧 MAi 无法解析时重新生成此表。文本和数组保留原类型。',
        '', '比对结果\t单机合并处理\t来源条目数\t相对 config 路径'
    ];
    const changes = [], unchanged = [];
    let count = 0, files = 0, merged = 0;
    try {
        for (const { name, rows } of unpack(bytes)) {
            if (tables && !tables.delete(name.toLowerCase())) continue;
            const file = name + '.json';
            const json = serialize(name, rows);
            const parsed = JSON.parse(json);
            const entries = typeof parsed === 'string' ? 1 : Object.keys(parsed).length;
            const targets = [path.join(clientFolder, file)];
            if (record(parsed)) {
                for (const relative of [file, path.join('game-config', file)]) {
                    if (fs.existsSync(path.join(config, relative))) targets.push(relative);
                }
            }
            for (const relative of targets) {
                writeTable(work, '原始导出', relative, json);
                const [status, action, written] = mergeTable(work, config, relative, name, parsed, json);
                const line = [status, action, entries, relative].join('\t');
                (status === '相同' ? unchanged : changes).push(line);
                if (written) merged++;
                files++;
            }
            if (++count % 100 === 0) console.log('已导出', count, '张表');
        }
        check(!tables?.size, '未找到指定表 ' + [...(tables || [])].join(', '));
        const report = [...header, ...changes, ...unchanged];
        fs.writeFileSync(path.join(work, '配置对比.txt'), '\uFEFF' + report.join('\r\n') + '\r\n');
        if (fs.existsSync(out)) out += '-' + path.basename(work).slice(-6);
        fs.renameSync(work, out);
    } catch (err) {
        fs.rmSync(work, { recursive: true, force: true });
        throw err;
    }
    console.log('导出 ' + count + ' 张表，共 ' + files + ' 份 JSON，' + changes.length + ' 份新增或不同。');
    console.log('单机合并生成 ' + merged + ' 份增量文件。');
    console.log('结果', out);
    console.log('未改动服务端。请先查看“配置对比.txt”，备份后使用“单机合并”。');
}

module.exports = { blocks, check, currentSource, decodeTable, maxBlock, record, serialize };

if (require.main === module) {
    if (process.argv.includes('--help')) {
        console.log('node unpack-cg1.cjs [cg1文件] [--tables Prop,Equipment] [--config 服务端配置目录] [--out 导出目录]');
        console.log('默认读取最新 gameresources XML 指向的 cg1，导出全部表。已有导出目录会自动加后缀。');
    } else {
        try { run(options(process.argv.slice(2))); }
        catch (err) {
            console.error('导出失败，' + err.message);
            process.exitCode = 1;
        }
    }
}
