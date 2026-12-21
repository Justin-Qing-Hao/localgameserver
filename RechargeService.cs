using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using System.Text.Json.Nodes;
using System.Threading;

/// <summary>
/// Local (simulated) top-up service.
///
/// Every recharge entry in the client funnels into <c>ExternalInterface.call("openPay", …)</c>,
/// which the local page turns into a request for the browser top-up page. This service owns
/// the account wallet behind that page:
///
///   * 1 元 = 100 点券
///   * the wallet lives on <c>user["ticket"]</c>, which is account level, so every save slot
///     (record) shares the same balance — no per-record copies
///   * a successful top-up is pushed to every connected client as <c>onRecharge</c> so the
///     in-game 点券 updates without relogging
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

	/// <summary>Serialises frame writes between the request loop and the top-up push.</summary>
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

	/// <summary>Current wallet, formatted for the web page.</summary>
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

	/// <summary>Credits <paramref name="yuan"/> yuan worth of 点券 to the shared wallet.</summary>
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
		// UPDATE_MONEY precedes setExp in the client, even when the level is unchanged.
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

	/// <summary>Opens the top-up page in the system browser (no-op if it was just opened).</summary>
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

	/// <summary>Pushes one event to every connected client, matching ServerPushMessageCmd.</summary>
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
