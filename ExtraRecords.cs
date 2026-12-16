using System;
using System.Collections.Generic;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;
using System.Threading.Tasks;

internal static class ExtraRecords
{

	private static object Get(object s, string name)
	{
		return s.GetType().GetField(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static void Set(object s, string name, object value)
	{
		s.GetType().GetField(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).SetValue(s, value);
	}

	private static JsonObject U(object s)
	{
		return (JsonObject)Get(s, "user");
	}

	private static JsonObject I(object s)
	{
		return (JsonObject)Get(s, "info");
	}

	private static int Number(JsonNode n, int fallback = 0)
	{
		try
		{
			return n?.GetValue<int>() ?? fallback;
		}
		catch
		{
			return fallback;
		}
	}

	private static string GroupKey(JsonObject user, int index)
	{
		string text = ((!(user["records"]?[index] is JsonObject jsonObject)) ? null : jsonObject["__dataId"]?.GetValue<string>());
		if (string.IsNullOrEmpty(text) || text.Length != 32)
		{
			throw new InvalidOperationException("missing independent record id");
		}
		string text2 = text;
		foreach (char character in text2)
		{
			if (!Uri.IsHexDigit(character))
			{
				throw new InvalidOperationException("invalid independent record id");
			}
		}
		return "slot-" + text;
	}

	private static string SlotPath(object state, string key)
	{
		string text = Path.Combine(Path.GetDirectoryName((string)Get(state, "path")), "independent-records");
		Directory.CreateDirectory(text);
		return Path.Combine(text, key + ".json");
	}

	private static void WriteSnapshot(string path, JsonObject info)
	{
		string text = path + ".new-" + Guid.NewGuid().ToString("N");
		try
		{
			File.WriteAllText(text, info.ToJsonString());
			File.Move(text, path, overwrite: true);
		}
		finally
		{
			if (File.Exists(text))
			{
				File.Delete(text);
			}
		}
	}

	private static bool ControlField(string key)
	{
		return key == "records" || key == "recordCount" || key.StartsWith("__");
	}

	private static JsonObject Account(JsonObject user)
	{
		JsonObject jsonObject = new JsonObject();
		foreach (KeyValuePair<string, JsonNode> item in user)
		{
			if (!ControlField(item.Key))
			{
				jsonObject[item.Key] = item.Value?.DeepClone();
			}
		}
		return jsonObject;
	}

	private static void LoadAccount(JsonObject user, JsonObject account)
	{
		List<string> list = new List<string>();
		foreach (KeyValuePair<string, JsonNode> item in user)
		{
			if (!ControlField(item.Key))
			{
				list.Add(item.Key);
			}
		}
		foreach (string item2 in list)
		{
			user.Remove(item2);
		}
		foreach (KeyValuePair<string, JsonNode> item3 in account)
		{
			if (!ControlField(item3.Key))
			{
				user[item3.Key] = item3.Value?.DeepClone();
			}
		}
	}

	private static JsonObject Snapshot(JsonObject user, JsonObject info)
	{
		return new JsonObject
		{
			["__snapshotVersion"] = 2,
			["account"] = Account(user),
			["info"] = info.DeepClone()
		};
	}

	private static bool Initialized(JsonObject record)
	{
		try
		{
			return record != null && record["__initialized"]?.GetValue<bool>() == true;
		}
		catch
		{
			return false;
		}
	}

	private static int Count(JsonArray arr)
	{
		int num = 0;
		foreach (JsonNode item in arr)
		{
			if (item is JsonObject && Number(item["status"]) != 0)
			{
				num++;
			}
		}
		return num;
	}

	private static JsonObject Empty(int index)
	{
		return new JsonObject
		{
			["status"] = 0,
			["index"] = index,
			["_id"] = "local-record-" + index,
			["createTime"] = 0,
			["lastLoginTime"] = 0,
			["sceneId"] = 1
		};
	}

	internal static void FinishRecords(object state)
	{
		JsonObject jsonObject = U(state);
		JsonArray existing = jsonObject["records"] as JsonArray;
		var result = new JsonArray();
		for (int i = 0; i < 16; i++)
		{
			result.Add(existing != null && i < existing.Count && existing[i] is JsonObject record
				? record.DeepClone() : Empty(i));
		}
		jsonObject["records"] = result;
		jsonObject["recordCount"] = Count(result);
		int num = Number(jsonObject["__activeSlot"]);
		if (num < 0 || num >= 16)
		{
			num = 0;
		}
		if (Number(jsonObject["__slotFormat"]) != 2)
		{
			for (int k = 8; k < 16; k++)
			{
				if (Number(result[k]?["status"]) != 0)
				{
					throw new InvalidOperationException("legacy extra slots need explicit migration");
				}
			}
			for (int l = 0; l < 8; l++)
			{
				if (result[l] is JsonObject jsonObject2 && Number(jsonObject2["status"]) != 0)
				{
					string text = Guid.NewGuid().ToString("N");
					jsonObject2["__dataId"] = text;
					jsonObject2["__initialized"] = true;
					WriteSnapshot(SlotPath(state, "slot-" + text), Snapshot(jsonObject, I(state)));
				}
			}
			jsonObject["__slotFormat"] = 2;
		}
		Set(state, "activeRecordIndex", num);
	}

	internal static void BeforeEnter(object state, JsonObject payload)
	{
		int num = Number(payload["index"]);
		JsonObject jsonObject = U(state);
		int num2 = Number(jsonObject["__activeSlot"]);
		if (num < 0 || num >= 16 || num2 < 0 || num2 >= 16)
		{
			throw new InvalidOperationException("invalid record index");
		}
		bool hasActive = Initialized(jsonObject["records"][num2] as JsonObject);
		if (num2 != num || !hasActive)
		{
			
			string key2 = GroupKey(jsonObject, num);
			string path = SlotPath(state, key2);
			JsonObject jsonObject2 = jsonObject["records"][num] as JsonObject;
			JsonObject jsonObject3 = null;
			if (File.Exists(path))
			{
				jsonObject3 = JsonNode.Parse(File.ReadAllText(path)) as JsonObject;
				if (jsonObject3 == null || Number(jsonObject3["__snapshotVersion"]) != 2 || !(jsonObject3["info"] is JsonObject) || !(jsonObject3["account"] is JsonObject))
				{
					throw new InvalidOperationException("invalid independent record snapshot");
				}
			}
			else if (Initialized(jsonObject2))
			{
				throw new InvalidOperationException("initialized independent record snapshot missing");
			}
			if (hasActive)
				WriteSnapshot(SlotPath(state, GroupKey(jsonObject, num2)), Snapshot(jsonObject, I(state)));
			JsonObject jsonObject4;
			if (jsonObject3 != null)
			{
				jsonObject4 = jsonObject3["info"].DeepClone().AsObject();
				LoadAccount(jsonObject, jsonObject3["account"].AsObject());
			}
			else
			{
				JsonObject user = (JsonObject)state.GetType().GetMethod("CreateUser", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, null);
				LoadAccount(jsonObject, Account(user));
				jsonObject4 = (JsonObject)state.GetType().GetMethod("CreateInfo", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { jsonObject });
				int num3 = Number(jsonObject2?["p2"]?["charId"]);
				if (num3 >= 2001 && num3 <= 2008)
				{
					JsonObject jsonObject5 = jsonObject4["p1"].DeepClone().AsObject();
					state.GetType().GetMethod("ApplyRoleLoadout", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[2] { jsonObject5, num3 });
					jsonObject4["p2"] = jsonObject5;
				}
			}
			Set(state, "info", jsonObject4);
			jsonObject2["__initialized"] = true;
		}
		jsonObject["__activeSlot"] = num;
	}

	internal static int RoleFor(object state, int index)
	{
		JsonArray jsonArray = (JsonArray)U(state)["records"];
		int fallback = ((index < 8) ? (2001 + index) : 2001);
		int value = Number(jsonArray[index]?["p1"]?["charId"], fallback);
		int num = Math.Abs(value) % 10;
		return (num >= 1 && num <= 8) ? (2000 + num) : 2001;
	}

	internal static Task<bool> OfflineAsset()
	{
		return Task.FromResult(result: false);
	}

	internal static void AtomicSave(GameState state)
	{
		AutomaticWardrobe.BeforeSave(state);
		SnapshotWriter.AtomicSave(state);
	}

	internal static JsonObject TryRoute(object state, string route, JsonObject payload)
	{
		if (route != "connector.roleHandler.createRecord" && route != "connector.roleHandler.deleteRecord" && route != "connector.entryHandler.entry")
		{
			return null;
		}
		int num = Number(payload["index"], -1);
		JsonObject jsonObject = U(state);
		if (!(jsonObject["records"] is JsonArray jsonArray) || num < 0 || num >= 16 || num >= jsonArray.Count)
		{
			return new JsonObject
			{
				["code"] = 400,
				["msg"] = "invalid record index"
			};
		}
		if (!(jsonArray[num] is JsonObject jsonObject2))
		{
			return new JsonObject
			{
				["code"] = 400,
				["msg"] = "missing record"
			};
		}
		if (route == "connector.entryHandler.entry")
		{
			int num2 = Number(jsonObject2["status"]);
			return (num2 != 0 && num2 != 3) ? null : new JsonObject
			{
				["code"] = 400,
				["msg"] = "record unavailable"
			};
		}
		if (route == "connector.roleHandler.createRecord")
		{
			if (Number(jsonObject2["status"]) != 0)
			{
				return new JsonObject
				{
					["code"] = 400,
					["msg"] = "record occupied"
				};
			}
			int num3 = Number(payload["roleId1"]);
			int num4 = Number(payload["roleId2"]);
			if (num3 < 2001 || num3 > 2008 || (num4 != 0 && (num4 < 2001 || num4 > 2008 || num4 == num3)))
			{
				return new JsonObject
				{
					["code"] = 400,
					["msg"] = "invalid role"
				};
			}
			long num5 = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
			jsonObject2["__dataId"] = Guid.NewGuid().ToString("N");
			jsonObject2["__initialized"] = false;
			jsonObject2["status"] = 1;
			jsonObject2["createTime"] = num5;
			jsonObject2["lastLoginTime"] = num5;
			jsonObject2["sceneId"] = 1;
			jsonObject2["p1"] = new JsonObject
			{
				["charId"] = num3,
				["level"] = 1,
				["name"] = "Local Player"
			};
			if (num4 != 0)
			{
				jsonObject2["p2"] = new JsonObject
				{
					["charId"] = num4,
					["level"] = 1,
					["name"] = "Local Player"
				};
			}
			jsonObject["recordCount"] = Count(jsonArray);
			state.GetType().GetMethod("Save", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(state, null);
			return new JsonObject
			{
				["code"] = 200,
				["record"] = jsonObject2.DeepClone(),
				["recordCount"] = Number(jsonObject["recordCount"])
			};
		}
		if (Number(jsonObject2["status"]) == 0 || Count(jsonArray) <= 1)
		{
			return new JsonObject
			{
				["code"] = 400,
				["msg"] = "cannot delete record"
			};
		}
		if (num == Number(jsonObject["__activeSlot"]))
		{
			int num6 = -1;
			for (int i = 0; i < jsonArray.Count; i++)
			{
				if (i != num && Number(jsonArray[i]?["status"]) != 0)
				{
					num6 = i;
					break;
				}
			}
			if (num6 < 0)
			{
				return new JsonObject
				{
					["code"] = 400,
					["msg"] = "cannot delete last record"
				};
			}
			var wallet = AccountWallet.Capture((GameState)state);
			BeforeEnter(state, new JsonObject { ["index"] = num6 });
			AccountWallet.Restore((GameState)state, wallet);
			Set(state, "activeRecordIndex", num6);
		}
		jsonArray[num] = Empty(num);
		jsonObject["recordCount"] = Count(jsonArray);
		state.GetType().GetMethod("Save", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(state, null);
		return new JsonObject
		{
			["code"] = 200,
			["recordCount"] = Number(jsonObject["recordCount"])
		};
	}

	internal static void AtomicSaveBeforeLocalSnapshotWriter(object P_0)
	{
		JsonObject info = new JsonObject
		{
			["user"] = U(P_0).DeepClone(),
			["info"] = I(P_0).DeepClone()
		};
		WriteSnapshot((string)Get(P_0, "path"), info);
	}
}
