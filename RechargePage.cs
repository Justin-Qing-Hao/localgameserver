using System.Text;

/// <summary>Self-contained top-up page served at <c>/recharge</c>.</summary>
internal static class RechargePage
{
	internal static readonly byte[] Html = Encoding.UTF8.GetBytes(Page);

	internal const string ContentType = "text/html; charset=utf-8";

	private const string Page = """
<!doctype html>
<html lang="zh-CN">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>本地充值 · 造梦西游 Online</title>
<style>
  :root {
    --bg: #1a1208;
    --panel: #2a1e10;
    --panel2: #35260f;
    --line: #6b4a1c;
    --gold: #ffcd68;
    --gold2: #ffb020;
    --text: #f6e6c8;
    --dim: #b39a72;
    --ok: #7fd67f;
    --bad: #ff8a7a;
  }
  * { box-sizing: border-box; }
  body {
    margin: 0; min-height: 100vh; background: radial-gradient(circle at 50% 0%, #3a2a12 0%, var(--bg) 60%);
    color: var(--text); font: 15px/1.6 "Microsoft YaHei", "PingFang SC", sans-serif;
    display: flex; justify-content: center; padding: 28px 16px 48px;
  }
  .wrap { width: 100%; max-width: 560px; }
  h1 { font-size: 21px; margin: 0 0 4px; color: var(--gold); letter-spacing: 1px; }
  .sub { color: var(--dim); font-size: 13px; margin-bottom: 18px; }
  .card {
    background: linear-gradient(180deg, var(--panel) 0%, var(--panel2) 100%);
    border: 2px solid var(--line); border-radius: 12px; padding: 18px 20px; margin-bottom: 16px;
    box-shadow: 0 6px 20px rgba(0,0,0,.45);
  }
  .row { display: flex; justify-content: space-between; align-items: baseline; gap: 12px; padding: 5px 0; }
  .row + .row { border-top: 1px dashed rgba(107,74,28,.5); }
  .label { color: var(--dim); font-size: 13px; }
  .value { font-weight: 700; color: var(--gold); }
  .value.big { font-size: 26px; color: var(--gold2); }
  .grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 10px; margin: 6px 0 14px; }
  button {
    font: inherit; cursor: pointer; border-radius: 8px; border: 2px solid var(--line);
    background: #241809; color: var(--text); padding: 10px 6px; transition: .12s;
  }
  button:hover { border-color: var(--gold); color: var(--gold); }
  button.on { background: #4a3410; border-color: var(--gold2); color: #fff; }
  .preset { font-weight: 700; }
  .preset small { display: block; font-weight: 400; font-size: 11px; color: var(--dim); }
  .custom { display: flex; gap: 8px; align-items: center; margin-bottom: 14px; }
  .custom input {
    flex: 1; font: inherit; padding: 9px 12px; border-radius: 8px;
    border: 2px solid var(--line); background: #1b1206; color: var(--text); outline: none;
  }
  .custom input:focus { border-color: var(--gold2); }
  .preview { text-align: center; padding: 12px; margin-bottom: 14px; border-radius: 8px; background: rgba(255,205,104,.08); }
  .preview b { color: var(--gold2); font-size: 22px; }
  .vipbar { height: 8px; margin-top: 8px; border-radius: 4px; background: #1b1206; overflow: hidden; border: 1px solid var(--line); }
  .vipbar > i { display: block; height: 100%; width: 0; background: linear-gradient(90deg, #f0a52a, #ffd982); transition: width .25s; }
  .pay {
    width: 100%; padding: 13px; font-size: 17px; font-weight: 700; border: none; border-radius: 10px;
    background: linear-gradient(180deg, #ffd982, #f0a52a); color: #4a2c06;
    box-shadow: 0 4px 0 #a06a12;
  }
  .pay:active { transform: translateY(2px); box-shadow: 0 2px 0 #a06a12; }
  .pay:disabled { filter: grayscale(.6); cursor: default; transform: none; }
  .msg { min-height: 24px; margin-top: 12px; text-align: center; font-size: 14px; }
  .msg.ok { color: var(--ok); }
  .msg.bad { color: var(--bad); }
  .note { color: var(--dim); font-size: 12px; line-height: 1.7; }
  .note b { color: var(--gold); }
</style>
</head>
<body>
<div class="wrap">
  <h1>本地充值（模拟）</h1>
  <div class="sub">1 元 = 100 点券 · 账号级余额，所有存档共享</div>

  <div class="card">
    <div class="row"><span class="label">账号</span><span class="value" id="account">—</span></div>
    <div class="row"><span class="label">当前角色</span><span class="value" id="role">—</span></div>
    <div class="row"><span class="label">当前点券</span><span class="value big" id="ticket">—</span></div>
    <div class="row"><span class="label">累计充值</span><span class="value" id="total">— 元</span></div>
    <div class="row"><span class="label">VIP 进度</span><span class="value" id="vip">—</span></div>
    <div class="vipbar"><i id="vipfill"></i></div>
    <div class="row"><span class="label">游戏连接</span><span class="value" id="online">—</span></div>
  </div>

  <div class="card">
    <div class="grid" id="presets"></div>
    <div class="custom">
      <input id="amount" type="number" min="1" step="1" placeholder="自定义金额（元）">
      <span class="label">元</span>
    </div>
    <div class="preview">到账 <b id="preview">0</b> 点券</div>
    <button class="pay" id="pay">立即充值</button>
    <div class="msg" id="msg"></div>
    <p>首次充值后可在游戏内领取首充礼包。</p>
  </div>

  <div class="note">
    · 本页只做<b>本地模拟</b>，不产生任何真实支付、不连接外部支付平台。<br>
    · 点券记在<b>账号</b>上，切换任意存档/角色都使用同一份余额。<br>
    · 每元同时增加 100 VIP 经验。升级后在游戏 VIP 面板领取等级礼包，再领取每日礼包。
  </div>
</div>

<script>
(function () {
  var PRESETS = [1, 10, 50, 100, 500, 1000];
  var RATE = 100;
  var selected = 10;
  var busy = false;

  var $ = function (id) { return document.getElementById(id); };

  function render() {
    $("preview").textContent = (selected > 0 ? selected * RATE : 0).toLocaleString();
    var nodes = $("presets").children;
    for (var i = 0; i < nodes.length; i++) {
      var v = Number(nodes[i].getAttribute("data-yuan"));
      nodes[i].className = "preset" + (v === selected ? " on" : "");
    }
  }

  function buildPresets() {
    var box = $("presets");
    box.innerHTML = "";
    PRESETS.forEach(function (yuan) {
      var b = document.createElement("button");
      b.className = "preset";
      b.setAttribute("data-yuan", yuan);
      b.innerHTML = yuan + " 元<small>" + (yuan * RATE) + " 点券</small>";
      b.onclick = function () {
        selected = yuan;
        $("amount").value = "";
        render();
      };
      box.appendChild(b);
    });
  }

  function say(text, ok) {
    var m = $("msg");
    m.textContent = text || "";
    m.className = "msg " + (ok ? "ok" : "bad");
  }

  function refresh() {
    var xhr = new XMLHttpRequest();
    xhr.open("GET", "/recharge/state", true);
    xhr.onload = function () {
      if (xhr.status !== 200) return;
      try {
        var d = JSON.parse(xhr.responseText);
        if (!d || !d.ok) return;
        $("account").textContent = d.account || "本地玩家";
        $("role").textContent = d.role || "未进入角色";
        $("ticket").textContent = Number(d.ticket || 0).toLocaleString();
        $("total").textContent = Number(d.totalRechargeMoney || 0).toLocaleString() + " 元";
        var lv = Number(d.vipLevel || 0);
        var exp = Number(d.vipExp || 0);
        var next = Number(d.vipNext || 0);
        $("vip").textContent = next > 0
          ? ("Lv." + lv + "　" + exp.toLocaleString() + " / " + next.toLocaleString())
          : ("Lv." + lv + "　已满级（" + exp.toLocaleString() + "）");
        $("vipfill").style.width = next > 0 ? Math.min(100, Math.max(0, exp * 100 / next)) + "%" : "100%";
        $("online").textContent = d.online > 0 ? ("已连接 " + d.online + " 个客户端") : "未连接（游戏未运行）";
        if (d.rate) RATE = d.rate;
      } catch (e) { /* ignore */ }
    };
    xhr.send();
  }

  function pay() {
    if (busy) return;
    var yuan = selected;
    var custom = Number($("amount").value);
    if ($("amount").value !== "") yuan = custom;
    
    if (!Number.isInteger(yuan) || yuan > 100000) { say("请输入 1 至 100000 之间的整数金额", false); return; }
    if (!(yuan > 0)) { say("请先选择或输入充值金额", false); return; }

    busy = true;
    $("pay").disabled = true;
    say("正在充值…", true);
    var xhr = new XMLHttpRequest();
    xhr.open("POST", "/recharge/pay", true);
    xhr.setRequestHeader("Content-Type", "application/json");
    xhr.onload = function () {
      busy = false;
      $("pay").disabled = false;
      var d = null;
      try { d = JSON.parse(xhr.responseText); } catch (e) { /* ignore */ }
      if (!d) { say("充值失败：服务端返回异常", false); return; }
      if (!d.ok) { say(d.message || "充值失败", false); return; }
      say(d.message || "充值成功", true);
      refresh();
    };
    xhr.onerror = function () {
      busy = false;
      $("pay").disabled = false;
      say("无法连接本地服务端，请确认游戏/服务端正在运行", false);
    };
    xhr.send(JSON.stringify({ amount: yuan }));
  }

  $("amount").oninput = function () {
    var v = Number(this.value);
    selected = Number.isInteger(v) && v > 0 && v <= 100000 ? v : 0;
    render();
  };
  $("pay").onclick = function(){pay(0);};

  buildPresets();
  render();
  refresh();
  setInterval(refresh, 2000);
})();
</script>
</body>
</html>
""";
}
