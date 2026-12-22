// Node.js 18+，只读取 HAR 内已保存的响应正文。
const fs = require('node:fs');
const path = require('node:path');
const {createHash} = require('node:crypto');

function safeName(raw) {
    let name = raw;
    try { name = decodeURIComponent(raw); } catch {}
    name = name.replace(/[<>:"/\\|?*\x00-\x1f]/g, '_').replace(/[ .]+$/g, '');
    if (!name || /^(con|prn|aux|nul|com[0-9¹²³]|lpt[0-9¹²³]) *(\.|$)/i.test(name)) name = '_' + name;
    return name;
}

// 游戏模式保留客户端目录结构，忽略同一页面加载的站点素材和统计请求。
function gamePath(url) {
    const asset = url.pathname.match(/\/(assets\/.*[^/])$/i);
    if (asset) return asset[1];
    const main = url.pathname.match(/\/(v\d+[\w.-]*\.swf|game\.swf)$/i);
    return main?.[1];
}

function decodeBody(content) {
    if (!content.encoding) return Buffer.from(content.text, 'utf8');
    if (content.encoding.toLowerCase() !== 'base64') throw Error('不支持的编码');
    const encoded = content.text.replace(/\s/g, '');
    if (!encoded || !/^[a-z0-9+/]+={0,2}$/i.test(encoded) || encoded.length % 4 === 1 ||
        (encoded.endsWith('=') && encoded.length % 4 !== 0))
        throw Error('Base64 数据不完整');
    return Buffer.from(encoded, 'base64');
}

function extract(file, gameOnly) {
    if (!/\.har$/i.test(file)) throw Error('请选择 .har 文件');
    const entries = JSON.parse(fs.readFileSync(file, 'utf8').replace(/^\uFEFF/, '')).log?.entries;
    if (!Array.isArray(entries)) throw Error('缺少 log.entries');
    const base = path.join(__dirname, '解包结果', path.basename(file));
    fs.mkdirSync(base, {recursive:true});
    const out = fs.mkdtempSync(path.join(base, gameOnly ? '游戏资源-' : '资源-'));
    const seen = new Map();
    const report = {files: [], missing: [], errors: []};
    let written = 0, skipped = 0, errors = 0, duplicates = 0;
    for (const [i, entry] of entries.entries()) {
        let relative;
        try {
            if (!/^https?:\/\//i.test(entry?.request?.url)) { skipped++; continue; }
            const url = new URL(entry.request.url);
            const resource = gameOnly ? gamePath(url) : url.host + url.pathname;
            if (!resource) { skipped++; continue; }
            const parts = resource.split('/').filter(Boolean).map(safeName);
            if (url.pathname.endsWith('/')) parts.push('index.html');
            relative = parts.join('/');
            const {content, status} = entry.response || {};
            // 206 只是文件片段，不能当作完整 SWF 写出。304 仅在 HAR 确实保存了正文时使用。
            const success = (status >= 200 && status < 300) || status === 304;
            if (!success || status === 206 || typeof content?.text !== 'string' || !content.text.length) {
                const reason = !success ? '请求未成功' : status === 206 ? '仅部分内容' : '未保存正文';
                if (gameOnly) report.missing.push({entry:i+1, path:relative, status, reason});
                skipped++;
                continue;
            }
            const dest = path.join(out, ...parts);
            const key = dest.toLowerCase();
            const data = decodeBody(content);
            const digest = createHash('sha256').update(data).digest('hex');
            if (!seen.has(key)) seen.set(key, new Set());
            if (seen.get(key).has(digest)) { duplicates++; continue; }
            fs.mkdirSync(path.dirname(dest), {recursive:true});
            const parsed = path.parse(dest);
            for (let n=0;;n++) {
                const target = n ? path.join(parsed.dir, parsed.name+'_'+n+parsed.ext) : dest;
                try {
                    fs.writeFileSync(target, data, {flag:'wx'});
                    if (gameOnly) report.files.push({entry:i+1, path:path.relative(out,target).split(path.sep).join('/'),
                        bytes:data.length, sha256:digest});
                    break;
                }
                catch (err) { if (err.code !== 'EEXIST') throw err; }
            }
            seen.get(key).add(digest);
            written++;
        } catch (err) {
            errors++;
            if (gameOnly) report.errors.push({entry:i+1, path:relative, reason:err.code || err.message});
            if (errors <= 5) console.error('第', i+1, '条失败', err.code || err.message);
        }
    }
    if (gameOnly) {
        fs.writeFileSync(path.join(out,'解包清单.json'), JSON.stringify(report,null,2));
        console.log('未取得完整正文', report.missing.length, '条，详情见解包清单.json');
    }
    console.log('已提取', written, '重复', duplicates, '跳过', skipped, '失败', errors);
    console.log('输出目录', out);
    if (errors) process.exitCode = 1;
}

let files = process.argv.slice(2);
const gameOnly = files[0] === '--game';
if (gameOnly) files.shift();
if (!files.length) files = fs.readdirSync(__dirname).filter(n=>/\.har$/i.test(n)).map(n=>path.join(__dirname,n));
if (!files.length) console.log('请将 HAR 文件放在脚本旁边，或拖到', gameOnly ? '解包游戏资源.cmd' : '自动解包.cmd', '上。');
for (const file of files) {
    console.log('正在解包', path.basename(file));
    try { extract(file, gameOnly); }
    catch (err) { console.error(err.message); process.exitCode = 1; }
}
