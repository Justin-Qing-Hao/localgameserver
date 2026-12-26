// node tests/Cg1Checks.cjs。使用项目随附的本地 cg1，所有写入都在独立临时目录中。
'use strict';
const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { spawnSync } = require('node:child_process');

const app = path.resolve(__dirname, '../bin/x64/Release/air_app');
const script = path.join(app, '解包文件/unpack-cg1.cjs');
const source = path.join(app, 'assets/data/cg1_20261221_1_local.swf');
const temp = fs.mkdtempSync(path.join(os.tmpdir(), 'cg1 测试-'));
const config = path.join(temp, 'config');
const out = path.join(temp, 'result');
const client = 'cg1_20261214_1_newConfig';
const raw = path.join(out, '原始导出/config');
const safe = path.join(out, '单机合并/config');
const read = (...parts) => JSON.parse(fs.readFileSync(path.join(...parts), 'utf8'));

function run(input, dest, ...args) {
    return spawnSync(process.execPath, [script, input, '--config', config, '--out', dest, ...args],
        { encoding: 'utf8', timeout: 120000 });
}

try {
    fs.mkdirSync(path.join(config, 'game-config'), { recursive: true });
    fs.mkdirSync(path.join(config, client));
    const custom = { 1097: { prevId: 80 }, custom: { name: '本地' } };
    fs.writeFileSync(path.join(config, 'Dungeon.json'), JSON.stringify(custom));
    fs.writeFileSync(path.join(config, 'game-config/Mall.json'), '{"1":{}}');
    fs.writeFileSync(path.join(config, client, 'MAi.json'), '{"1":');
    const result = run(source, out, '--tables', 'Dungeon,Mall,MAi,filterworld,Behavior');
    assert.equal(result.status, 0, result.stderr);
    assert.equal(fs.readdirSync(path.join(raw, client)).length, 5);
    assert.equal(read(raw, 'Dungeon.json')[1097].prevId, '-1');
    assert.deepEqual(read(config, 'Dungeon.json'), custom);
    const merged = read(safe, 'Dungeon.json');
    assert.equal(merged[1097].prevId, 80);
    assert.equal(merged.custom.name, '本地');
    assert.equal(merged[1].name, read(raw, client, 'Dungeon.json')[1].name);
    assert.ok(!fs.existsSync(path.join(safe, 'game-config/Mall.json')));
    assert.ok(Array.isArray(read(raw, client, 'filterworld.json')));
    assert.equal(typeof read(raw, client, 'Behavior.json'), 'string');
    const ai = read(safe, client, 'MAi.json')[10240];
    assert.equal(ai.children[0].parent, ai.id);
    const bad = path.join(temp, '截断.swf');
    fs.writeFileSync(bad, fs.readFileSync(source).subarray(0, 21000));
    const failed = path.join(temp, 'failed');
    assert.equal(run(bad, failed).status, 1);
    assert.ok(!fs.existsSync(failed));
    assert.equal(fs.readFileSync(path.join(config, client, 'MAi.json'), 'utf8'), '{"1":');
    console.log('PASS cg1 选表、目录映射、单机配置保留、父引用、截断回滚');
} finally {
    fs.rmSync(temp, { recursive: true, force: true });
}
