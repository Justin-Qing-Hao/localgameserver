// node tests/Cg1WriteChecks.cjs，写入仅发生在临时目录。使用项目中的真实 CG1 做往返测试。
'use strict';
const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { spawnSync } = require('node:child_process');
const dir = path.resolve(__dirname, '../bin/x64/Release/air_app/解包文件');
const { blocks, currentSource, decodeTable, serialize } = require(path.join(dir,'unpack-cg1.cjs'));
const temp = fs.mkdtempSync(path.join(os.tmpdir(), 'CG1 回写测试-'));
const source = path.join(temp, 'cg1 副本.swf');
const output = path.join(temp, '新配置.swf');
const input = path.join(temp, '修改的表');
const original = fs.readFileSync(currentSource());
const entries = [...blocks(original)];
const get = (set, name) => set.find(e => e.name === name);
const read = name => JSON.parse(serialize(name, decodeTable(get(entries,name).file)));
const write = (name, value) => {
    const file = path.join(input, name + '.json');
    fs.writeFileSync(file, '\uFEFF' + JSON.stringify(value, null, 2));
    return file;
};
function run(expected, ...args) {
    const result = spawnSync(process.execPath, [path.join(dir,'pack-cg1.cjs'), ...args],
        { encoding:'utf8', input:'\n', timeout:90000 });
    assert.equal(result.status, expected, result.stdout + result.stderr);
    return result.stdout + result.stderr;
}

try {
    fs.mkdirSync(input);
    fs.writeFileSync(source,original);
    const config = read('FashionExtract');
    const f = config[1], n = f.extractLevMax;
    f.extractLevMax = n + 1;
    const file = write('FashionExtract',config);
    assert.match(run(1,source,file,'--in-place'), /extractExp/);
    f.extractExp += ';60000';
    f.basicAtt += ';1.30';
    f.suitAtt += ';1.30';
    write('FashionExtract',config);
    const bad = path.join(temp,'Prop.json');
    fs.writeFileSync(bad,'{"100":1,"\\u003100":2}');
    assert.match(run(1,source,file,bad,'--in-place'),/重复/);
    fs.writeFileSync(bad,'{"bad":');
    run(1,source,bad,'--in-place');
    fs.writeFileSync(bad,'[]');
    assert.match(run(1,source,bad,'--in-place'),/根类型/);
    assert.match(run(1,source,file,file,'--in-place'),/同名表/);
    const unknown = write('WrongTable', {});
    assert.match(run(1,source,file,unknown,'--in-place'),/没有这些表/);
    fs.unlinkSync(unknown);
    assert.match(run(0,source,file,'--interactive'), /取消/);
    assert.ok(!fs.existsSync(path.join(temp,'回写备份')));
    assert.deepEqual(fs.readFileSync(source),original);

    const ai = read('MAi');
    ai[10240].name = '回写父引用';
    write('MAi', ai);
    const words = read('filterworld');
    words.push('多字节字符 😀', false, true, null, -1, 127, 128, 16384, 2097152, -268435456,
        268435455, 268435456, 1.25, '多字节字符 😀');
    write('filterworld',words);
    const behavior = read('Behavior') + '\n';
    write('Behavior',behavior);
    run(0,source,input,'--out',output);
    assert.deepEqual(fs.readFileSync(source),original);
    const next = fs.readFileSync(output), updated = [...blocks(next)];
    assert.deepEqual(updated.map(e=>e.name),entries.map(e=>e.name));
    const aiRead = decodeTable(get(updated,'MAi').file);
    assert.equal(aiRead[10240].children[0].parent,aiRead[10240]);
    assert.equal(aiRead[10240].name,ai[10240].name);
    assert.deepEqual(decodeTable(get(updated,'filterworld').file),words);
    assert.equal(decodeTable(get(updated,'Behavior').file),behavior);
    assert.equal(decodeTable(get(updated,'FashionExtract').file)[1].extractLevMax,n+1);
    for (const [i,old] of entries.entries()) {
        if (['MAi','Behavior','filterworld','FashionExtract'].includes(old.name)) continue;
        assert.ok(original.subarray(old.start,old.end).equals(next.subarray(updated[i].start,updated[i].end)),old.name);
    }
    assert.match(run(1,source,input,'--out',output),/已存在/);
    run(0,source,file,'--in-place');
    const backups = path.join(temp,'回写备份');
    assert.deepEqual(fs.readFileSync(path.join(backups,fs.readdirSync(backups)[0])),original);
    assert.equal(decodeTable(get([...blocks(fs.readFileSync(source))],'FashionExtract').file)[1].extractLevMax,n+1);
    assert.match(run(0,source,file,'--in-place'), /未改变/);
    assert.equal(fs.readdirSync(backups).length,1);
    assert.ok(!fs.readdirSync(temp).some(f=>f.endsWith('.tmp')));
    console.log('PASS 回写、原块保留、字符串/数组/父引用、异常保护、另存、备份和重复执行');
} finally {
    fs.rmSync(temp,{recursive:true,force:true});
}
