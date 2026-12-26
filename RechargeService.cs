using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using System.Text.Json.Nodes;
using System.Threading;

/// <summary>
/// 本地模拟充值。客户端通过 openPay 打开网页，每元增加 100 点券。
/// 在游戏状态锁内更新共享钱包并保存，释放锁后依次推送 VIP 和余额。
/// </summary>
internal static class RechargeService
{
	internal const int PointsPerYuan = 100;

	private const int MaxYuanPerTopUp = 100000;

	private static readonly object gate = new object();

	private static readonly Dictionary<Stream, bool> connections = new Dictionary<Stream, bool>();

	private static readonly Dictionary<Stream, SemaphoreSlim> writeGates = new Dictionary<Stream, SemaphoreSlim>();

	private static DateTime lastLaunch = DateTime.MinValue;

	internal static void Attach(Stream stream)
	{
		lock (gate)
		{
			connections[stream] = true;
			writeGates[stream] = new SemaphoreSlim(1, 1);
		}
	}

	internal static void Detach(Stream stream)
	{
		lock (gate)
		{
			connections.Remove(stream);
			writeGates.Remove(stream);
		}
	}

	/// <summary>请求应答和充值推送共用每条连接的写锁，防止两帧字节交错。</summary>
	internal static SemaphoreSlim WriteGate(Stream stream)
	{
		lock (gate)
		{
			if (!writeGates.TryGetValue(stream, out SemaphoreSlim semaphore))
			{
				semaphore = new SemaphoreSlim(1, 1);
				writeGates[stream] = semaphore;
			}
			return semaphore;
		}
	}

	/// <summary>在同一状态锁内读取余额、角色和 VIP，供充值页轮询。</summary>
	internal static JsonObject Snapshot(GameState s)
	{
		JsonObject user = s.user;
		lock (s.stateGate)
		{
			JsonObject record = s.info["p1"] as JsonObject;
			JsonObject vip = s.info["vip"] as JsonObject;
			int level = GameState.ReadInt(vip, "level", 0);
			return new JsonObject
			{
				["ok"] = true,
				["ticket"] = s.GetMoney("ticket"),
				["rate"] = PointsPerYuan,
				["rechargeMoney"] = GameState.ReadInt(user, "rechargeMoney", 0),
				["totalRechargeMoney"] = GameState.ReadInt(user, "totalRechargeMoney", GameState.ReadInt(user, "rechargeMoney", 0)),
				["vipLevel"] = level,
				["vipExp"] = GameState.ReadInt(vip, "exp", 0),
				["vipNext"] = VipProgress.NextThreshold(s, level),
				["account"] = GameState.ReadString(user, "name", "本地玩家"),
				["role"] = GameState.ReadString(record, "name", string.Empty),
				["online"] = ConnectionCount()
			};
		}
	}

	/// <summary>校验整元金额和余额上限，保存成功后才通知在线客户端。</summary>
	internal static JsonObject Pay(GameState s, int yuan)
	{
		if (yuan <= 0)
		{
			return Fail("充值金额必须大于 0");
		}
		if (yuan > MaxYuanPerTopUp)
		{
			return Fail($"单次充值不能超过 {MaxYuanPerTopUp} 元");
		}
		long points = (long)yuan * PointsPerYuan;
		int remain;
		int total;
		JsonObject vip;
		lock (s.stateGate)
		{
			int ticket = s.GetMoney("ticket");
			if (ticket + points > int.MaxValue)
			{
				return Fail("点券数量已达上限");
			}
			// HTTP 充值不经过游戏请求的异常回滚，保存失败时也必须撤销余额和 VIP 变化。
			var oldUser = s.user.DeepClone().AsObject();
			var oldInfo = s.info.DeepClone().AsObject();
			try
			{
				s.Wallet.Credit("ticket", (int)points);
				remain = s.Wallet.Get("ticket");
				int paid = GameState.ReadInt(s.user, "rechargeMoney", 0);
				total = checked(GameState.ReadInt(s.user, "totalRechargeMoney", paid) + yuan);
				s.user["rechargeMoney"] = checked(paid + yuan);
				s.user["totalRechargeMoney"] = total;
				vip = VipProgress.Apply(s, total);
				s.Save();
			}
			catch (Exception error)
			{
				s.user = oldUser;
				s.info = oldInfo;
				DiagnosticLog.Write("[recharge] rollback: " + error.Message);
				return Fail("充值未保存，已撤销本次充值");
			}
		}
		// 先推 VIP（客户端 initData 会换掉 level），再推 onRecharge（会触发 UPDATE_MONEY 重绘面板），
		// 否则面板刷新时读到的还是旧等级。
		int vipExp = GameState.ReadInt(vip, "exp", 0);
		int level = GameState.ReadInt(vip, "level", 0);
		// 客户端先触发 UPDATE_MONEY 再调用 setExp，即使等级未变也要先同步 VIP。
		Broadcast("onVIPUpgrade", new JsonObject { ["vip"] = vip.DeepClone() });
		// 客户端把这个 total 直接塞给 VipModelManager.setExp，所以必须是 VIP 经验而不是元
		Broadcast("onRecharge", new JsonObject
		{
			["remain"] = remain,
			["total"] = vipExp
		});
		JsonObject jsonObject = Snapshot(s);
		jsonObject["ok"] = true;
		jsonObject["add"] = (int)points;
		jsonObject["yuan"] = yuan;
		jsonObject["vipLevel"] = level;
		jsonObject["vipExp"] = vipExp;
		jsonObject["message"] = $"充值成功：{yuan} 元 → {points} 点券";
		return jsonObject;
	}

	/// <summary>使用系统浏览器打开充值页，两秒内重复调用只返回原地址。</summary>
	internal static JsonObject Launch(string url)
	{
		lock (gate)
		{
			if ((DateTime.UtcNow - lastLaunch).TotalSeconds < 2.0)
			{
				return new JsonObject { ["ok"] = true, ["url"] = url, ["deduplicated"] = true };
			}
			lastLaunch = DateTime.UtcNow;
		}
		try
		{
			global::System.Diagnostics.Process.Start(new global::System.Diagnostics.ProcessStartInfo
			{
				FileName = url,
				UseShellExecute = true
			});
			return new JsonObject { ["ok"] = true, ["url"] = url };
		}
		catch (Exception ex)
		{
			DiagnosticLog.Write("[recharge] launch failed: " + ex.Message);
			return new JsonObject { ["ok"] = false, ["url"] = url, ["error"] = "无法打开浏览器，请手动访问 " + url };
		}
	}

	private static int ConnectionCount()
	{
		lock (gate)
		{
			return connections.Count;
		}
	}

	private static JsonObject Fail(string message)
	{
		return new JsonObject
		{
			["ok"] = false,
			["message"] = message
		};
	}

	/// <summary>按 ServerPushMessageCmd 的帧格式广播。复制连接清单后释放集合锁，再逐个写入。</summary>
	private static void Broadcast(string routeName, JsonObject payload)
	{
		byte[] route = Encoding.UTF8.GetBytes(routeName);
		byte[] body = Encoding.UTF8.GetBytes(payload.ToJsonString());
		int length = 2 + route.Length + body.Length;
		byte[] frame = new byte[4 + length];
		frame[0] = 4;
		frame[1] = (byte)(length >> 16);
		frame[2] = (byte)(length >> 8);
		frame[3] = (byte)length;
		frame[4] = 6;
		frame[5] = (byte)route.Length;
		Buffer.BlockCopy(route, 0, frame, 6, route.Length);
		Buffer.BlockCopy(body, 0, frame, 6 + route.Length, body.Length);

		List<Stream> targets;
		lock (gate)
		{
			targets = new List<Stream>(connections.Keys);
		}
		List<Stream> dead = new List<Stream>();
		foreach (Stream stream in targets)
		{
			SemaphoreSlim writeGate = WriteGate(stream);
			if (!writeGate.Wait(2000))
			{
				continue;
			}
			try
			{
				stream.Write(frame, 0, frame.Length);
				stream.Flush();
			}
			catch
			{
				dead.Add(stream);
			}
			finally
			{
				writeGate.Release();
			}
		}
		if (dead.Count == 0)
		{
			return;
		}
		lock (gate)
		{
			foreach (Stream stream2 in dead)
			{
				connections.Remove(stream2);
				writeGates.Remove(stream2);
			}
		}
	}
}
