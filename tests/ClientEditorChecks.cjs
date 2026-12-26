// 独立的 Edge 回归。实际目录仅用于检查识别逻辑，发布和覆盖测试写到浏览器临时文件系统。
const { chromium } = require('playwright-core');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { pathToFileURL } = require('node:url');

const app = path.resolve(process.argv[2] || path.join(__dirname, '../bin/x64/Release/air_app'));
const editor = path.join(app, '界面编辑器.html');

async function main() {
  const browser = await chromium.launch({channel:'msedge', headless:true});
  try {
    const page = await browser.newPage();
    page.setDefaultTimeout(5000);
    await page.goto(pathToFileURL(editor).href);
    // 使用浏览器分配的原生目录句柄，覆盖文件名限制。仅模拟目录选择器返回值。
    const cdp = await page.context().newCDPSession(page);
    for (const folder of [app, path.dirname(app)]) {
      await page.evaluate(() => {
        window.selectedDir = null;
        document.ondragover = e => e.preventDefault();
        document.ondrop = async e => {
          e.preventDefault();
          window.selectedDir = await e.dataTransfer.items[0].getAsFileSystemHandle();
        };
      });
      for (const type of ['dragEnter', 'dragOver', 'drop']) {
        await cdp.send('Input.dispatchDragEvent', {
          type, x:160, y:80, data:{items:[], files:[folder], dragOperationsMask:1}
        });
      }
      await page.waitForFunction(() => window.selectedDir);
      const actual = await page.evaluate(async () => {
        window.showDirectoryPicker = async () => window.selectedDir;
        await connect();
        return folder.name;
      });
      assert.equal(actual, path.basename(app));
      console.log('目录识别通过', folder);
    }

    // 新建隔离来源，避免改变玩家当前的布局。模拟单机版实际目录结构。
    await page.route('http://127.0.0.1:8000/editor.html',
      route => route.fulfill({path:editor, contentType:'text/html; charset=utf-8'}));
    await page.goto('http://127.0.0.1:8000/editor.html');
    await page.evaluate(async html => {
      const root = await navigator.storage.getDirectory();
      const client = await root.getDirectoryHandle('air_app', {create:true});
      async function put(dir,name,text) {
        const stream = await (await dir.getFileHandle(name,{create:true})).createWritable();
        await stream.write(text);
        await stream.close();
      }
      const wrong = await root.getDirectoryHandle('wrong', {create:true});
      await put(wrong,'index.html','<title>其他页面</title>');
      window.showDirectoryPicker = async () => wrong;
      let error = '';
      try { await connect(); } catch(e) { error = e.message; }
      if (!error.includes('没有加载') || folder) throw Error('误认了其他网页目录');

      await put(client,'index.html',html);
      window.showDirectoryPicker = async () => root;
      await publish();
      const original = JSON.stringify(doc);
      if (await read(client) !== original || await read(root) !== null) throw Error('发布位置错误');
      doc = blank();
      window.showDirectoryPicker = async () => client;
      await connect();
      if (JSON.stringify(doc) !== original) throw Error('重连后布局不同');

      const external = JSON.stringify(blank());
      await put(client,fileName,external);
      error = '';
      try { await publish(); } catch(e) { error = e.message; }
      if (!error.includes('外部修改') || await read(client) !== external) throw Error('未保护外部修改');
    }, fs.readFileSync(path.join(app,'index.html'),'utf8'));
    console.log('错误目录、发布、回读、外部修改保护检查通过');
  } finally {
    await browser.close();
  }
}
main().catch(error => { console.error(error); process.exitCode = 1; });
