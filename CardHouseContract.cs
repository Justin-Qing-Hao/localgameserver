using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class CardHouseContract
{

	private static object Field(object s, string k)
	{
		return s.GetType().GetField(k, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static object Call(object s, string n, object[] a)
	{
		return s.GetType().GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(s, a);
	}

	private static object Helper(object s, string t, string n, object[] a)
	{
		return s.GetType().Assembly.GetType(t).GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, a);
	}

	private static JsonObject Info(object s)
	{
		return (JsonObject)Field(s, "info");
	}

	private static JsonObject O(JsonNode n)
	{
		return n as JsonObject;
	}

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int fallback = 0)
	{
		int result;
		return int.TryParse(S(n), NumberStyles.Integer, CultureInfo.InvariantCulture, out result) ? result : fallback;
	}

	private static JsonObject Ensure(JsonObject p, string k)
	{
		JsonObject jsonObject = O(p[k]);
		if (jsonObject == null)
		{
			jsonObject = (JsonObject)(p[k] = new JsonObject());
		}
		return jsonObject;
	}

	private static JsonObject Empty(JsonObject p, string k)
	{
		return O(p[k]) ?? new JsonObject();
	}

	private static JsonObject Error(string m)
	{
		return new JsonObject
		{
			["code"] = 400,
			["error"] = m,
			["msg"] = m
		};
	}

	private static JsonObject Table(object s, string n)
	{
		return JsonNode.Parse((string)Helper(s, "ConfigFiles", "ReadAllText", new object[1] { Path.Combine((string)Field(s, "featureConfigRoot"), "game-config", n + ".json") })).AsObject();
	}

	private static JsonObject Row(object s, string t, int id)
	{
		return O(Table(s, t)[id.ToString(CultureInfo.InvariantCulture)]);
	}

	private static JsonObject Active(object s)
	{
		return Helper(s, "StoryPrototype", "ActiveRecord", new object[1] { s }) as JsonObject;
	}

	private static JsonObject Reply()
	{
		return new JsonObject { ["code"] = 200 };
	}

	private static JsonObject Fields(JsonObject info)
	{
		return new JsonObject
		{
			["landform"] = Empty(info, "landform").DeepClone(),
			["landformBooth"] = Empty(info, "landformBooth").DeepClone(),
			["landformPublish"] = Empty(info, "landformPublish").DeepClone()
		};
	}

	private static void Save(object s)
	{
		Call(s, "Save", Array.Empty<object>());
	}

	private static long Now()
	{
		return DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
	}

	private static int Quantity(JsonObject info, int id)
	{
		long num = 0L;
		JsonObject p = Empty(info, "bag");
		string[] array = new string[2] { "cardItem", "item" };
		foreach (string k in array)
		{
			foreach (KeyValuePair<string, JsonNode> item in Empty(p, k))
			{
				JsonObject jsonObject = O(item.Value);
				if (jsonObject != null && N(jsonObject["id"]) == id)
				{
					num += Math.Max(0, N(jsonObject["count"]));
				}
			}
		}
		return (int)Math.Min(2147483647L, num);
	}

	private static void RemoveItem(JsonObject info, int id, int count)
	{
		JsonObject p = Ensure(info, "bag");
		string[] array = new string[2] { "cardItem", "item" };
		foreach (string k in array)
		{
			JsonObject jsonObject = Ensure(p, k);
			List<string> list = new List<string>();
			foreach (KeyValuePair<string, JsonNode> item in jsonObject)
			{
				JsonObject jsonObject2 = O(item.Value);
				if (jsonObject2 != null && N(jsonObject2["id"]) == id && count != 0)
				{
					int num = Math.Min(Math.Max(0, N(jsonObject2["count"])), count);
					jsonObject2["count"] = N(jsonObject2["count"]) - num;
					count -= num;
					if (N(jsonObject2["count"]) == 0)
					{
						list.Add(item.Key);
					}
				}
			}
			foreach (string item2 in list)
			{
				jsonObject.Remove(item2);
			}
		}
		if (count != 0)
		{
			throw new InvalidDataException("Card cost changed during transaction");
		}
	}

	private static string Cost(object s, JsonObject row, bool apply, out JsonArray consumed)
	{
		consumed = new JsonArray();
		JsonObject info = Info(s);
		string[] array = S(row["consume_type"]).Split(';');
		string[] array2 = S(row["consume_subType"]).Split(';');
		string[] array3 = S(row["consume_count"]).Split(';');
		if (array.Length != array2.Length || array.Length != array3.Length)
		{
			return "消耗配置不完整";
		}
		Dictionary<string, int> dictionary = new Dictionary<string, int>();
		Dictionary<int, int> dictionary2 = new Dictionary<int, int>();
		for (int i = 0; i < array.Length; i++)
		{
			if (!int.TryParse(array3[i], out var result) || result < 0)
			{
				return "消耗配置无效";
			}
			if (result == 0)
			{
				continue;
			}
			checked
			{
				if (array[i] == "coin")
				{
					if (array2[i] != "spirit" && array2[i] != "fairyMoney" && array2[i] != "ticket")
					{
						return "暂不支持此消耗类型";
					}
					dictionary.TryGetValue(array2[i], out var value);
					dictionary[array2[i]] = value + result;
					continue;
				}
				if (array[i] == "item")
				{
					if (!int.TryParse(array2[i], out var result2) || result2 <= 0)
					{
						return "道具配置无效";
					}
					dictionary2.TryGetValue(result2, out var value2);
					dictionary2[result2] = value2 + result;
					continue;
				}
				return "暂不支持此消耗类型";
			}
		}
		foreach (KeyValuePair<string, int> item in dictionary)
		{
			if ((int)Call(s, "GetMoney", new object[1] { item.Key }) < item.Value)
			{
				return (item.Key == "fairyMoney") ? "仙魄不足" : "货币不足";
			}
		}
		foreach (KeyValuePair<int, int> item2 in dictionary2)
		{
			if (Quantity(info, item2.Key) < item2.Value)
			{
				return "招妖幡道具不足";
			}
		}
		if (!apply)
		{
			return null;
		}
		foreach (KeyValuePair<string, int> item3 in dictionary)
		{
			Call(s, "SetMoney", new object[2]
			{
				item3.Key,
				(int)Call(s, "GetMoney", new object[1] { item3.Key }) - item3.Value
			});
			consumed.Add(new JsonObject
			{
				["type"] = "coin",
				["subType"] = item3.Key,
				["count"] = item3.Value
			});
		}
		foreach (KeyValuePair<int, int> item4 in dictionary2)
		{
			RemoveItem(info, item4.Key, item4.Value);
			consumed.Add(new JsonObject
			{
				["type"] = "item",
				["subType"] = item4.Key,
				["count"] = item4.Value
			});
		}
		return null;
	}

	private static JsonObject Activate(object s, JsonObject r, bool booth)
	{
		string text = (booth ? "landformBooth" : "landform");
		string propertyName = (booth ? "boothId" : "landformId");
		int num = N(r[propertyName]);
		JsonObject jsonObject = Row(s, booth ? "LandformBooth" : "Landform", num);
		if (jsonObject == null)
		{
			return Error("所选项目不存在");
		}
		JsonObject p = Info(s);
		JsonObject jsonObject2 = O(Empty(p, text)[num.ToString()]);
		if (jsonObject2 != null)
		{
			return new JsonObject
			{
				["code"] = 200,
				[text] = jsonObject2.DeepClone(),
				["consume"] = new JsonArray()
			};
		}
		string text2 = Cost(s, jsonObject, apply: false, out var consumed);
		if (text2 != null)
		{
			return Error(text2);
		}
		Cost(s, jsonObject, apply: true, out consumed);
		JsonObject jsonObject3 = new JsonObject { ["id"] = num };
		if (booth)
		{
			jsonObject3["userdata"] = new JsonObject();
		}
		Ensure(p, text)[num.ToString()] = jsonObject3;
		Save(s);
		return new JsonObject
		{
			["code"] = 200,
			[text] = jsonObject3.DeepClone(),
			["consume"] = consumed
		};
	}

	private static JsonObject Upgrade(object s, JsonObject request)
	{
		JsonObject jsonObject = Table(s, "Card");
		int num = N(request["cardId"]);
		JsonObject jsonObject2 = O(jsonObject[num.ToString()]);
		if (jsonObject2 == null || N(jsonObject2["level"]) != 1 || N(jsonObject2["originalCardId"]) != num)
		{
			return Error("招妖幡配置不存在");
		}
		JsonObject p = Ensure(Info(s), "bag");
		JsonObject jsonObject3 = Empty(p, "card");
		JsonObject jsonObject4 = null;
		string text = null;
		foreach (KeyValuePair<string, JsonNode> item in jsonObject3)
		{
			JsonObject jsonObject5 = O(item.Value);
			JsonObject jsonObject6 = ((jsonObject5 == null) ? null : O(jsonObject[S(jsonObject5["id"])]));
			if (jsonObject6 != null && N(jsonObject6["originalCardId"]) == num)
			{
				jsonObject4 = jsonObject5;
				text = item.Key;
				break;
			}
		}
		JsonObject jsonObject7 = ((jsonObject4 == null) ? jsonObject2 : O(jsonObject[S(O(jsonObject[S(jsonObject4["id"])])["nextCardId"])]));
		if (jsonObject7 == null)
		{
			return Error("招妖幡已满阶");
		}
		string text2 = Cost(s, jsonObject7, apply: false, out var consumed);
		if (text2 != null)
		{
			return Error(text2);
		}
		Cost(s, jsonObject7, apply: true, out consumed);
		string text3 = ((jsonObject4 == null) ? ("local_card_" + Guid.NewGuid().ToString("N")) : S(jsonObject4["entityId"]));
		if (text3.Length == 0)
		{
			text3 = text;
		}
		JsonObject jsonObject8 = new JsonObject
		{
			["id"] = N(jsonObject7["id"]),
			["entityId"] = text3,
			["type"] = "card",
			["count"] = 1,
			["level"] = N(jsonObject7["level"])
		};
		jsonObject3 = Ensure(p, "card");
		if (text != null)
		{
			jsonObject3.Remove(text);
		}
		jsonObject3[text3] = jsonObject8;
		if (jsonObject4 != null)
		{
			foreach (KeyValuePair<string, JsonNode> item2 in Empty(Info(s), "landformBooth"))
			{
				JsonObject jsonObject9 = O(item2.Value);
				JsonObject jsonObject10 = ((jsonObject9 == null) ? null : O(jsonObject9["userdata"]));
				JsonArray jsonArray = ((jsonObject10 == null) ? null : (jsonObject10["ul"] as JsonArray));
				if (jsonArray == null)
				{
					continue;
				}
				bool flag = false;
				foreach (JsonNode item3 in jsonArray)
				{
					if (!(item3 is JsonArray jsonArray2))
					{
						continue;
					}
					foreach (JsonNode item4 in jsonArray2)
					{
						if (item4 is JsonArray { Count: 3 } jsonArray3 && S(jsonArray3[2]) == text3 && N(jsonArray3[1]) == N(jsonObject4["id"]))
						{
							jsonArray3[1] = N(jsonObject7["id"]);
							flag = true;
						}
					}
				}
				if (flag)
				{
					string text4 = ValidateLayout(s, jsonObject10, out var normalized);
					if (text4 != null)
					{
						throw new InvalidDataException("Upgrade invalidated layout: " + text4);
					}
					normalized["boothId"] = N(jsonObject9["id"]);
					jsonObject9["userdata"] = normalized;
				}
			}
		}
		Save(s);
		JsonObject jsonObject11 = Fields(Info(s));
		jsonObject11["code"] = 200;
		jsonObject11["give"] = new JsonArray(new JsonObject
		{
			["type"] = "card",
			["subType"] = N(jsonObject7["id"]),
			["count"] = 1,
			["data"] = jsonObject8.DeepClone()
		});
		jsonObject11["consume"] = consumed;
		return jsonObject11;
	}

	private static string ValidateLayout(object s, JsonObject user, out JsonObject normalized)
	{
		normalized = null;
		if (user == null)
		{
			return "缺少关卡内容";
		}
		int num = N(user["landformId"]);
		JsonObject jsonObject = Row(s, "Landform", num);
		if (jsonObject == null || !Empty(Info(s), "landform").ContainsKey(num.ToString()))
		{
			return "请先购买此地形";
		}
		string text = S(user["name"]).Trim();
		if (text.Length == 0 || text.Length > 6)
		{
			return "关卡名称须为1到6个字符";
		}
		string text2 = text;
		foreach (char c in text2)
		{
			if (char.IsControl(c))
			{
				return "关卡名称无效";
			}
		}
		if (!(user["ul"] is JsonArray { Count: >=1, Count: <=5 } jsonArray))
		{
			return "关卡需有1到5波";
		}
		JsonObject jsonObject2 = Table(s, "Card");
		JsonObject jsonObject3 = Empty(Empty(Info(s), "bag"), "card");
		string[] array = S(jsonObject["tokenMaxNum"]).Split(';');
		Dictionary<string, int> dictionary = new Dictionary<string, int>();
		HashSet<int> hashSet = new HashSet<int>();
		bool flag = false;
		int num2 = 0;
		for (int j = 0; j < jsonArray.Count; j++)
		{
			if (!(jsonArray[j] is JsonArray { Count: <=8 } jsonArray2))
			{
				return "每波最多8个位置";
			}
			if (jsonArray2.Count == 0)
			{
				flag = true;
				continue;
			}
			if (flag)
			{
				return "中间波次不能为空";
			}
			int num3 = 0;
			foreach (JsonNode item in jsonArray2)
			{
				if (!(item is JsonArray { Count: 3 } jsonArray3))
				{
					return "招妖幡位置数据无效";
				}
				int num4 = N(jsonArray3[0]);
				int num5 = N(jsonArray3[1]);
				string text3 = S(jsonArray3[2]);
				if (num4 < j * 8 + 1 || num4 > (j + 1) * 8 || !hashSet.Add(num4))
				{
					return "招妖幡位置重复或越界";
				}
				JsonObject jsonObject4 = O(jsonObject3[text3]);
				if (jsonObject4 == null)
				{
					foreach (KeyValuePair<string, JsonNode> item2 in jsonObject3)
					{
						JsonObject jsonObject5 = O(item2.Value);
						if (jsonObject5 != null && S(jsonObject5["entityId"]) == text3)
						{
							jsonObject4 = jsonObject5;
							break;
						}
					}
				}
				JsonObject jsonObject6 = O(jsonObject2[num5.ToString()]);
				if (jsonObject4 == null || jsonObject6 == null || N(jsonObject4["id"]) != num5)
				{
					return "只能使用已激活且当前阶级的招妖幡";
				}
				bool flag2 = (num4 - 1) % 8 == 3 || (num4 - 1) % 8 == 4;
				if (flag2 != (N(jsonObject6["cardType"]) == 3))
				{
					return "招妖幡与位置类型不符";
				}
				dictionary.TryGetValue(text3, out var value);
				value++;
				if (value > N(jsonObject6["battleNum"]))
				{
					return "招妖幡出战数量超限";
				}
				dictionary[text3] = value;
				num3 += N(jsonObject6["token"]);
				num2 += N(jsonObject6["token"]) * N(jsonObject6["level"]);
			}
			if (j >= array.Length || num3 > int.Parse(array[j]))
			{
				return "本波令牌数超出地形限制";
			}
		}
		if (hashSet.Count == 0)
		{
			return "至少需要一波招妖幡";
		}
		normalized = new JsonObject
		{
			["landformId"] = num,
			["name"] = text,
			["ul"] = jsonArray.DeepClone(),
			["defensive"] = num2,
			["localOnly"] = true
		};
		return null;
	}

	private static JsonObject SaveLayout(object s, JsonObject request)
	{
		int num = N(request["boothId"]);
		JsonObject jsonObject = O(Empty(Info(s), "landformBooth")[num.ToString()]);
		if (jsonObject == null)
		{
			return Error("请先启用关卡位置");
		}
		string text = ValidateLayout(s, O(request["userdata"]), out var normalized);
		if (text != null)
		{
			return Error(text);
		}
		normalized["boothId"] = num;
		jsonObject["userdata"] = normalized;
		Save(s);
		return new JsonObject
		{
			["code"] = 200,
			["boothData"] = jsonObject.DeepClone()
		};
	}

	private static JsonObject Publish(object s, JsonObject request)
	{
		int num = N(request["boothId"]);
		JsonObject jsonObject = Info(s);
		JsonObject jsonObject2 = O(Empty(jsonObject, "landformBooth")[num.ToString()]);
		if (jsonObject2 == null)
		{
			return Error("请先启用并保存关卡");
		}
		string text = ValidateLayout(s, O(jsonObject2["userdata"]), out var normalized);
		if (text != null)
		{
			return Error(text);
		}
		normalized["boothId"] = num;
		string text2 = S(Active(s)["_id"]);
		string text3 = "local-" + text2 + "-" + num;
		JsonObject jsonObject3 = Ensure(jsonObject, "__localLandformPublished");
		JsonObject jsonObject4 = O(jsonObject3[num.ToString()]);
		if (jsonObject4 == null || S(jsonObject4["userdata"]) != S(normalized))
		{
			jsonObject3[num.ToString()] = new JsonObject
			{
				["id"] = num,
				["rid"] = text2,
				["uid"] = "local",
				["entityId"] = text3,
				["userdata"] = normalized.DeepClone(),
				["updateTime"] = Now(),
				["enterCount"] = 0,
				["successCount"] = 0,
				["failCount"] = 0,
				["localOnly"] = true
			};
		}
		Ensure(jsonObject, "landformPublish")[num.ToString()] = new JsonObject
		{
			["localOnly"] = true,
			["time"] = 0,
			["rewardTime"] = 0,
			["failCount"] = 0
		};
		Save(s);
		JsonObject jsonObject5 = Fields(jsonObject);
		jsonObject5["code"] = 200;
		jsonObject5["localOnly"] = true;
		return jsonObject5;
	}

	private static JsonObject Published(object s, JsonObject request)
	{
		string text = S(request["rid"]);
		if (text.Length > 0 && text != S(Active(s)["_id"]))
		{
			return Error("本地仅显示当前存档的发布记录");
		}
		JsonArray jsonArray = new JsonArray();
		foreach (KeyValuePair<string, JsonNode> item in Empty(Info(s), "__localLandformPublished"))
		{
			if (item.Value is JsonObject)
			{
				jsonArray.Add(item.Value.DeepClone());
			}
		}
		return new JsonObject
		{
			["code"] = 200,
			["data"] = jsonArray,
			["localOnly"] = true
		};
	}

	private static void ProjectCardItems(object s, JsonObject entry)
	{
		JsonObject jsonObject = O(entry["bag"]);
		if (jsonObject == null)
		{
			return;
		}
		JsonObject jsonObject2 = O(jsonObject["item"]);
		if (jsonObject2 == null)
		{
			return;
		}
		HashSet<int> hashSet = new HashSet<int>();
		foreach (KeyValuePair<string, JsonNode> item in Table(s, "Card"))
		{
			JsonObject jsonObject3 = O(item.Value);
			if (jsonObject3 == null)
			{
				continue;
			}
			string[] array = S(jsonObject3["consume_type"]).Split(';');
			string[] array2 = S(jsonObject3["consume_subType"]).Split(';');
			for (int i = 0; i < array.Length && i < array2.Length; i++)
			{
				if (array[i] == "item" && int.TryParse(array2[i], out var result))
				{
					hashSet.Add(result);
				}
			}
		}
		JsonObject jsonObject4 = Ensure(jsonObject, "cardItem");
		List<string> list = new List<string>();
		foreach (KeyValuePair<string, JsonNode> item2 in jsonObject2)
		{
			JsonObject jsonObject5 = O(item2.Value);
			if (jsonObject5 != null && hashSet.Contains(N(jsonObject5["id"])))
			{
				string propertyName = item2.Key;
				int num = 0;
				while (jsonObject4.ContainsKey(propertyName))
				{
					propertyName = item2.Key + "_item_" + ++num;
				}
				jsonObject4[propertyName] = jsonObject5.DeepClone();
				list.Add(item2.Key);
			}
		}
		foreach (string item3 in list)
		{
			jsonObject2.Remove(item3);
		}
	}

	internal static JsonObject Handle(object s, string route, JsonObject request)
	{
		if (route.StartsWith("scene.cardHandler.", StringComparison.Ordinal))
		{
			if (Active(s) == null)
			{
				return Error("请先进入存档");
			}
			return route switch
			{
				"scene.cardHandler.activeLandformBooth" => Activate(s, request, booth: true), 
				"scene.cardHandler.activeLandform" => Activate(s, request, booth: false), 
				"scene.cardHandler.upgrade" => Upgrade(s, request), 
				"scene.cardHandler.saveLandform" => SaveLayout(s, request), 
				"scene.cardHandler.publishLandform" => Publish(s, request), 
				"scene.cardHandler.getPublishLandform" => Published(s, request), 
				"scene.cardHandler.getLandformLog" => new JsonObject
				{
					["code"] = 200,
					["rows"] = new JsonArray(),
					["localOnly"] = true
				}, 
				"scene.cardHandler.getReward" => Error("本地发布不参与联网挑战与发布奖励"), 
				_ => Error("本地版暂不支持此藏宝洞联网功能"), 
			};
		}
		JsonObject jsonObject = (JsonObject)Call(s, "HandleCoreBeforeCardHouse", new object[2] { route, request });
		if (route == "connector.entryHandler.entry" && N(jsonObject["code"]) == 200 && O(jsonObject["info"]) != null)
		{
			JsonObject jsonObject2 = O(jsonObject["info"]);
			foreach (KeyValuePair<string, JsonNode> item in Fields(Info(s)))
			{
				jsonObject2[item.Key] = item.Value.DeepClone();
			}
			ProjectCardItems(s, jsonObject2);
		}
		return jsonObject;
	}
}
