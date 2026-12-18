// Node.js 18+，只读取 HAR 内已保存的响应正文。
const fs = require('node:fs');
const path = require('node:path');

function safeName(raw) {
    let name = raw;
    try { name = decodeURIComponent(raw); } catch {}
    name = name.replace(/[<>:"/\\|?*\x00-\x1f]/g, '_').replace(/[ .]+$/g, '');
    if (!name || /^(con|prn|aux|nul|com[0-9]|lpt[0-9])(\.|$)/i.test(name)) name = '_' + name;
    return name;
}

function extract(file) {
    if (!/\.har$/i.test(file)) throw Error('请选择 .har 文件');
    const entries = JSON.parse(fs.readFileSync(file, 'utf8').replace(/^\uFEFF/, '')).log?.entries;
    if (!Array.isArray(entries)) throw Error('缺少 log.entries');
    const base = path.join(__dirname, '解包结果', path.basename(file));
    fs.mkdirSync(base, {recursive:true});
    const out = fs.mkdtempSync(path.join(base, '资源-'));
    const seen = new Map();
    let written = 0, skipped = 0, errors = 0;
    for (const [i, entry] of entries.entries()) {
        try {
            const content = entry.response?.content;
            if (typeof content?.text !== 'string' || !content.text.length ||
                entry.response.status < 200 || entry.response.status >= 300 ||
                !/^https?:\/\//i.test(entry.request?.url)) {
                skipped++;
                continue;
            }
            const url = new URL(entry.request.url);
            const parts = url.pathname.split('/').filter(Boolean).map(safeName);
            if (url.pathname.endsWith('/')) parts.push('index.html');
            const dest = path.join(out, safeName(url.host), ...parts);
            const key = dest.toLowerCase();
            let data;
            if (content.encoding === 'base64') {
                const encoded = content.text.replace(/\s/g, '');
                if (!/^[a-z0-9+/]*={0,2}$/i.test(encoded) || encoded.length % 4 === 1)
                    throw Error('Base64 数据不完整');
                data = Buffer.from(encoded, 'base64');
            } else if (!content.encoding) {
                data = Buffer.from(content.text, 'utf8');
            } else throw Error('不支持的编码');
            const digest = require('node:crypto').createHash('sha256').update(data).digest('hex');
            if (!seen.has(key)) seen.set(key, new Set());
            if (seen.get(key).has(digest)) { skipped++; continue; }
            fs.mkdirSync(path.dirname(dest), {recursive:true});
            const parsed = path.parse(dest);
            for (let n=0;;n++) {
                const target = n ? path.join(parsed.dir, parsed.name+'_'+n+parsed.ext) : dest;
                try { fs.writeFileSync(target, data, {flag:'wx'}); break; }
                catch (err) { if (err.code !== 'EEXIST') throw err; }
            }
            seen.get(key).add(digest);
            written++;
        } catch (err) {
            errors++;
            if (errors <= 5) console.error('第', i+1, '条失败', err.code || err.message);
        }
    }
    console.log('已提取', written, '跳过空响应、重复或非成功请求', skipped, '失败', errors);
    console.log('输出目录', out);
    if (errors) process.exitCode = 1;
}

let files = process.argv.slice(2);
if (!files.length) files = fs.readdirSync(__dirname).filter(n=>/\.har$/i.test(n)).map(n=>path.join(__dirname,n));
if (!files.length) console.log('请将 HAR 文件放在脚本旁边，或拖到自动解包.cmd 上。');
for (const file of files) {
    console.log('正在解包', path.basename(file));
    try { extract(file); }
    catch (err) { console.error(err.message); process.exitCode = 1; }
}
