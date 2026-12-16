using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class AchievementHandlerContract
{

	private const string Key = "__localAchievement";

	private static readonly Dictionary<string, JsonObject> Cache = new Dictionary<string, JsonObject>();

	private static JsonObject O(JsonNode n)
	{
		return n as JsonObject;
	}

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int d = 0)
	{
		decimal result;
		return (decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result == decimal.Truncate(result) && result >= -2147483648m && result <= 2147483647m) ? ((int)result) : d;
	}

	private static string K(int n)
	{
		return n.ToString(CultureInfo.InvariantCulture);
	}

	private static JsonObject Table(GameState s, string name)
	{
		string path = (string)s.featureConfigRoot;
		string text = Path.Combine(path, name + ".json");
		string text2 = Path.Combine(path, "game-config", name + ".json");
		if (!File.Exists(text) && File.Exists(text2))
		{
			text = text2;
		}
		lock (Cache)
		{
			if (Cache.TryGetValue(text, out var value))
			{
				return value;
			}
			value = JsonNode.Parse((string)s.GetType().Assembly.GetType("ConfigFiles").GetMethod("ReadAllText", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { text })).AsObject();
			Cache[text] = value;
			return value;
		}
	}

	private static JsonObject Rules(GameState s)
	{
		JsonObject jsonObject = Table(s, "LocalAchievementRules");
		if (N(jsonObject["version"]) != 1 || O(jsonObject["tasks"]) == null || O(jsonObject["tiers"]) == null)
		{
			throw new InvalidDataException("Invalid achievement rules");
		}
		return jsonObject;
	}

	private static bool Active(GameState s)
	{
		JsonObject jsonObject = O((JsonNode)s.user);
		JsonArray jsonArray = jsonObject?["records"] as JsonArray;
		int num = N(jsonObject?["__activeSlot"], -1);
		return jsonArray != null && num >= 0 && num < jsonArray.Count && N(jsonArray[num]?["status"]) != 0 && O(s.info?["p1"]) != null;
	}

	private static string Record(GameState s)
	{
		JsonObject jsonObject = (JsonObject)s.user;
		return S(jsonObject["records"]?[N(jsonObject["__activeSlot"])]?["_id"]);
	}

	private static string Owner(GameState s)
	{
		JsonObject jsonObject = (JsonObject)s.user;
		return string.Concat(str2: S((jsonObject["records"]?[N(jsonObject["__activeSlot"])])?["__dataId"]), str0: Record(s), str1: "|");
	}

	private static bool True(JsonNode n)
	{
		return S(n) == "true" || N(n) == 1;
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

	private static JsonObject State(GameState s, JsonObject rules)
	{
		JsonObject jsonObject = s.info;
		JsonObject jsonObject2 = O(jsonObject["__localAchievement"]);
		if (jsonObject2 != null)
		{
			if (N(jsonObject2["version"]) != 1 || S(jsonObject2["record"]) != Record(s) || S(jsonObject2["owner"]) != Owner(s) || O(jsonObject2["done"]) == null || O(jsonObject2["claimed"]) == null || O(jsonObject2["tiers"]) == null)
			{
				throw new InvalidDataException("Invalid achievement save state");
			}
			return jsonObject2;
		}
		if (jsonObject["__localAchievement"] != null)
		{
			throw new InvalidDataException("Invalid achievement save state");
		}
		JsonObject jsonObject3 = new JsonObject
		{
			["version"] = 1,
			["record"] = Record(s),
			["owner"] = Owner(s),
			["revision"] = 0,
			["done"] = new JsonObject(),
			["claimed"] = new JsonObject(),
			["tiers"] = new JsonObject(),
			["observedFrom"] = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds()
		};
		JsonObject jsonObject4 = new JsonObject();
		string[] array = new string[3] { "achievementPoints", "achievement", "achieveReward" };
		foreach (string propertyName in array)
		{
			if (jsonObject[propertyName] != null)
			{
				jsonObject4[propertyName] = jsonObject[propertyName].DeepClone();
			}
		}
		if (jsonObject["quest"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				string propertyName2 = K(N(item?["id"]));
				if (rules["tasks"]?[propertyName2] != null && N(item?["status"]) == 3)
				{
					jsonObject3["done"][propertyName2] = true;
					jsonObject3["claimed"][propertyName2] = true;
				}
			}
		}
		string[] array2 = new string[2] { "achieveReward", "achievement" };
		foreach (string text in array2)
		{
			JsonObject jsonObject5 = O((!(text == "achievement")) ? jsonObject[text] : O(jsonObject[text])?["reward"]);
			if (jsonObject5 == null)
			{
				continue;
			}
			foreach (KeyValuePair<string, JsonNode> item2 in jsonObject5)
			{
				if (rules["tiers"]?[item2.Key] != null && True(item2.Value))
				{
					jsonObject3["tiers"][item2.Key] = true;
				}
			}
		}
		if (jsonObject4.Count > 0)
		{
			jsonObject3["legacySnapshot"] = jsonObject4;
		}
		jsonObject["__localAchievement"] = jsonObject3;
		return jsonObject3;
	}

	private static int Points(JsonObject state, JsonObject rules)
	{
		int num = 0;
		foreach (KeyValuePair<string, JsonNode> item in (JsonObject)state["claimed"])
		{
			if (True(item.Value) && rules["tasks"]?[item.Key] != null)
			{
				JsonNode jsonNode = rules["tasks"][item.Key];
				JsonNode jsonNode2 = rules["pointRewards"]?[S(jsonNode["rewardId"])];
				if (S(jsonNode2?["type"]) != "coin" || S(jsonNode2?["subType"]) != "achievementPoints" || N(jsonNode2?["count"]) < 1)
				{
					throw new InvalidDataException("Invalid achievement points");
				}
				num = checked(num + N(jsonNode2["count"]));
			}
		}
		return num;
	}

	private static bool Prerequisite(JsonObject task, JsonObject state)
	{
		string[] array = S(task["preTaskId"]).Split(';');
		foreach (string text in array)
		{
			if (text != "-1" && !True(state["claimed"]?[text]))
			{
				return false;
			}
		}
		return true;
	}

	private static void Own(JsonNode node, HashSet<int> ids)
	{
		JsonObject jsonObject = O(node);
		if (jsonObject != null)
		{
			int num = N(jsonObject["id"]);
			if (num > 0 && N(jsonObject["count"], 1) > 0)
			{
				ids.Add(num);
			}
		}
	}

	private static void Bucket(JsonNode node, HashSet<int> ids)
	{
		JsonObject jsonObject = O(node);
		if (jsonObject == null)
		{
			return;
		}
		foreach (KeyValuePair<string, JsonNode> item in jsonObject)
		{
			Own(item.Value, ids);
		}
	}

	private static void Gems(JsonNode node, HashSet<int> ids)
	{
		JsonObject jsonObject = O(O(node)?["inlay"]);
		if (jsonObject == null)
		{
			return;
		}
		foreach (KeyValuePair<string, JsonNode> item in jsonObject)
		{
			int num = N(item.Value);
			if (num > 0)
			{
				ids.Add(num);
			}
		}
	}

	private static bool AnyId(JsonObject row, HashSet<int> ids)
	{
		string[] array = S(row["targetId"]).Split(';');
		foreach (string s in array)
		{
			if (int.TryParse(s, out var result) && ids.Contains(result))
			{
				return true;
			}
		}
		return false;
	}

	private static bool Meets(JsonObject task, JsonObject info, HashSet<int> gems, HashSet<int> magic, HashSet<int> titles, HashSet<int> equips, Dictionary<int, int> passes)
	{
		int num = N(task["taskType"]);
		int num2 = N(task["targetNum"]);
		string propertyName = S(task["targetId"]);
		switch (num)
		{
		case 3:
			return Math.Max(N(info["p1"]?["level"]), N(info["p2"]?["level"])) >= num2;
		case 76:
		{
			int value;
			return passes.TryGetValue(N(task["targetId"]), out value) && value >= Math.Max(1, num2);
		}
		case 16:
		{
			string[] array = new string[2] { "p1", "p2" };
			foreach (string propertyName2 in array)
			{
				JsonObject jsonObject = O(info[propertyName2]?["equipments"]?[propertyName]);
				if (jsonObject != null && N(jsonObject["id"]) > 0 && N(jsonObject["level"]) >= num2)
				{
					return true;
				}
			}
			return false;
		}
		case 2:
			return AnyId(task, gems);
		case 84:
			return AnyId(task, equips);
		case 69:
			if (N(task["treeType"]) == 301)
			{
				return AnyId(task, magic);
			}
			break;
		}
		if (num == 69 && N(task["treeType"]) == 302)
		{
			return AnyId(task, titles);
		}
		throw new InvalidDataException("Unsupported achievement condition in enabled rules");
	}

	private static bool Observe(GameState s)
	{
		if (!Active(s))
		{
			return false;
		}
		JsonObject jsonObject = Rules(s);
		JsonObject jsonObject2 = s.info;
		bool flag = jsonObject2["__localAchievement"] == null;
		JsonObject jsonObject3 = State(s, jsonObject);
		bool flag2 = flag;
		HashSet<int> hashSet = new HashSet<int>();
		HashSet<int> hashSet2 = new HashSet<int>();
		HashSet<int> hashSet3 = new HashSet<int>();
		HashSet<int> hashSet4 = new HashSet<int>();
		JsonObject jsonObject4 = O(jsonObject2["bag"]);
		if (jsonObject4 != null)
		{
			string[] array = new string[3] { "item", "warehouseItem", "superWareHouseItem" };
			foreach (string propertyName in array)
			{
				Bucket(jsonObject4[propertyName], hashSet);
			}
			Bucket(jsonObject4["magicWeapon"], hashSet2);
			Bucket(jsonObject4["title"], hashSet3);
			Bucket(jsonObject4["equip"], hashSet4);
			string[] array2 = new string[2] { "equip", "magicWeapon" };
			foreach (string propertyName2 in array2)
			{
				JsonObject jsonObject5 = O(jsonObject4[propertyName2]);
				if (jsonObject5 == null)
				{
					continue;
				}
				foreach (KeyValuePair<string, JsonNode> item in jsonObject5)
				{
					Gems(item.Value, hashSet);
				}
			}
		}
		string[] array3 = new string[2] { "p1", "p2" };
		foreach (string propertyName3 in array3)
		{
			JsonObject jsonObject6 = O(jsonObject2[propertyName3]?["equipments"]);
			if (jsonObject6 == null)
			{
				continue;
			}
			Own(jsonObject6["amulet"], hashSet2);
			Own(jsonObject6["title"], hashSet3);
			foreach (KeyValuePair<string, JsonNode> item2 in jsonObject6)
			{
				if (item2.Key == "weapon" || item2.Key == "armor" || item2.Key == "helmet" || item2.Key == "ornament" || item2.Key == "amulet")
				{
					Own(item2.Value, hashSet4);
					Gems(item2.Value, hashSet);
				}
			}
		}
		Dictionary<int, int> dictionary = new Dictionary<int, int>();
		if (jsonObject2["dungeon"] is JsonArray jsonArray)
		{
			foreach (JsonNode item3 in jsonArray)
			{
				int key = N(item3?["id"]);
				int num = N(item3?["passNum"]);
				dictionary.TryGetValue(key, out var value);
				if (num > value)
				{
					dictionary[key] = num;
				}
			}
		}
		foreach (KeyValuePair<string, JsonNode> item4 in (JsonObject)jsonObject["tasks"])
		{
			if (!True(jsonObject3["done"][item4.Key]) && Meets((JsonObject)item4.Value, jsonObject2, hashSet, hashSet2, hashSet3, hashSet4, dictionary))
			{
				jsonObject3["done"][item4.Key] = true;
				flag2 = true;
			}
		}
		int num2 = Points(jsonObject3, jsonObject);
		if (N(jsonObject2["achievementPoints"], -1) != num2)
		{
			jsonObject2["achievementPoints"] = num2;
			flag2 = true;
		}
		if (!JsonNode.DeepEquals(O(jsonObject2["achievement"])?["reward"], jsonObject3["tiers"]))
		{
			JsonObject jsonObject7 = O(jsonObject2["achievement"]) ?? new JsonObject();
			jsonObject7["reward"] = jsonObject3["tiers"].DeepClone();
			if (O(jsonObject2["achievement"]) == null)
			{
				jsonObject2["achievement"] = jsonObject7;
			}
			flag2 = true;
		}
		if (flag2)
		{
			jsonObject3["revision"] = checked(N(jsonObject3["revision"]) + 1);
		}
		return flag2;
	}

	internal static void Save(GameState s)
	{
		lock (s.stateGate)
		{
			JsonObject jsonObject = s.info;
			JsonObject jsonObject2 = new JsonObject();
			if (jsonObject != null)
			{
				string[] array = new string[3] { "__localAchievement", "achievementPoints", "achievement" };
				foreach (string propertyName in array)
				{
					if (jsonObject.ContainsKey(propertyName))
					{
						jsonObject2[propertyName] = jsonObject[propertyName]?.DeepClone();
					}
				}
			}
			try
			{
				Observe(s);
			}
			catch (Exception)
			{
				if (jsonObject != null)
				{
					string[] array2 = new string[3] { "__localAchievement", "achievementPoints", "achievement" };
					foreach (string propertyName2 in array2)
					{
						if (jsonObject2.ContainsKey(propertyName2))
						{
							jsonObject[propertyName2] = jsonObject2[propertyName2]?.DeepClone();
						}
						else
						{
							jsonObject.Remove(propertyName2);
						}
					}
				}
			}
			s.SaveBeforeLocalAchievement();
		}
	}

	private static JsonArray Tasks(GameState s, JsonObject rules)
	{
		JsonObject jsonObject = State(s, rules);
		JsonArray jsonArray = new JsonArray();
		foreach (KeyValuePair<string, JsonNode> item in (JsonObject)rules["tasks"])
		{
			JsonObject jsonObject2 = (JsonObject)item.Value;
			int num = (True(jsonObject["claimed"][item.Key]) ? 3 : ((!True(jsonObject["done"][item.Key]) || !Prerequisite(jsonObject2, jsonObject)) ? 1 : 2));
			jsonArray.Add(new JsonObject
			{
				["id"] = N(jsonObject2["id"]),
				["taskClass"] = 88,
				["status"] = num,
				["progress"] = new JsonObject { ["local"] = (True(jsonObject["done"][item.Key]) ? 1 : 0) }
			});
		}
		return jsonArray;
	}

	private static JsonObject Snapshot(GameState s, JsonObject rules)
	{
		JsonObject jsonObject = State(s, rules);
		return new JsonObject
		{
			["record"] = Record(s),
			["owner"] = Owner(s),
			["revision"] = N(jsonObject["revision"]),
			["tasks"] = Tasks(s, rules),
			["achievementPoints"] = Points(jsonObject, rules),
			["achieveReward"] = jsonObject["tiers"].DeepClone()
		};
	}

	private static string Gate(GameState s)
	{
		if (!Active(s))
		{
			return "请先进入有效存档";
		}
		JsonObject jsonObject = s.info;
		if (Math.Max(N(jsonObject["p1"]?["level"]), N(jsonObject["p2"]?["level"])) < 30)
		{
			return "成就需要角色达到30级";
		}
		bool flag = (bool)s.GetType().Assembly.GetType("StoryPrototype").GetMethod("IsStory", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { s });
		bool flag2 = !flag;
		if (jsonObject["dungeon"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (N(item?["id"]) == 1 && N(item?["passNum"]) > 0)
				{
					flag2 = true;
				}
			}
		}
		if (!flag2)
		{
			return "请先通关碧玉径";
		}
		JsonArray jsonArray2 = (JsonArray)s.BuildClientQuestSnapshot();
		foreach (JsonNode item2 in jsonArray2)
		{
			if (N(item2?["id"]) == 1 && N(item2?["status"]) == 3)
			{
				return null;
			}
		}
		return "请先提交前置主线任务";
	}

	private static JsonObject Result(GameState s, JsonObject rules)
	{
		return new JsonObject
		{
			["code"] = 200,
			["localAchievement"] = Snapshot(s, rules)
		};
	}

	private static void Delta(Dictionary<int, long> quantities, int id, long count)
	{
		quantities.TryGetValue(id, out var value);
		quantities[id] = checked(value + count);
	}

	internal static Dictionary<int, long> Quantities(JsonObject info)
	{
		JsonObject jsonObject = O(info["bag"]);
		if (jsonObject == null || O(jsonObject["item"]) == null)
		{
			throw new InvalidDataException("Missing item bag");
		}
		Dictionary<int, long> dictionary = new Dictionary<int, long>();
		string[] array = new string[2] { "item", "cardItem" };
		foreach (string propertyName in array)
		{
			JsonObject jsonObject2 = O(jsonObject[propertyName]);
			if (jsonObject2 == null)
			{
				if (jsonObject[propertyName] != null)
				{
					throw new InvalidDataException("Invalid item bucket");
				}
				continue;
			}
			foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
			{
				JsonObject jsonObject3 = O(item.Value);
				int num = N(jsonObject3?["id"]);
				int num2 = N(jsonObject3?["count"], -1);
				if (num < 1 || num2 < 0)
				{
					throw new InvalidDataException("Invalid item stack");
				}
				Delta(dictionary, num, num2);
			}
		}
		return dictionary;
	}

	private static JsonArray Rewards(JsonObject row, JsonObject props)
	{
		string[] array = S(row["subType"]).Split(',');
		string[] array2 = S(row["count"]).Split(',');
		if (array.Length < 1 || array.Length != array2.Length)
		{
			throw new InvalidDataException("Invalid achievement amounts");
		}
		JsonArray jsonArray = new JsonArray();
		HashSet<int> hashSet = new HashSet<int>();
		for (int i = 0; i < array.Length; i++)
		{
			if (!int.TryParse(array[i], NumberStyles.None, CultureInfo.InvariantCulture, out var result) || !int.TryParse(array2[i], NumberStyles.None, CultureInfo.InvariantCulture, out var result2) || result < 1 || result2 < 1 || !hashSet.Add(result))
			{
				throw new InvalidDataException("Invalid achievement item");
			}
			JsonObject jsonObject = O(props[K(result)]);
			int num = N(jsonObject?["isConsume"], -1);
			if (jsonObject == null || S(jsonObject["type"]) != "item" || num < 0 || num > 2)
			{
				throw new InvalidDataException("Missing achievement item definition");
			}
			jsonArray.Add(new JsonObject
			{
				["type"] = "item",
				["subType"] = result,
				["count"] = result2,
				["isConsume"] = num
			});
		}
		return jsonArray;
	}

	private static int Slots(Dictionary<int, long> quantities, JsonObject props, bool consumable)
	{
		int num = 0;
		foreach (KeyValuePair<int, long> quantity in quantities)
		{
			if (quantity.Value > 0)
			{
				int num2 = N(O(props[K(quantity.Key)])?["isConsume"]);
				if (num2 != 2 && num2 == 1 == consumable)
				{
					num++;
				}
			}
		}
		return num;
	}

	internal static string Capacity(JsonObject info, JsonObject props, Dictionary<int, long> before, Dictionary<int, long> after)
	{
		foreach (KeyValuePair<int, long> item in after)
		{
			if (item.Value < 0 || item.Value > int.MaxValue)
			{
				return "物品数量已达上限，奖励未领取";
			}
		}
		JsonObject jsonObject = O(info["bag"]);
		int num = N(jsonObject["itemBagMax"], 500);
		int num2 = N(jsonObject["consumablesBagMax"], 500);
		if (num < 0 || num2 < 0)
		{
			throw new InvalidDataException("Invalid bag capacity");
		}
		if (Slots(after, props, consumable: false) > Math.Max(num, Slots(before, props, consumable: false)) || Slots(after, props, consumable: true) > Math.Max(num2, Slots(before, props, consumable: true)))
		{
			return "背包空间不足，请整理后领取；本次奖励未领取";
		}
		return null;
	}

	internal static void VerifyGrant(JsonObject info, Dictionary<int, long> expected)
	{
		Dictionary<int, long> dictionary = Quantities(info);
		foreach (KeyValuePair<int, long> item in expected)
		{
			dictionary.TryGetValue(item.Key, out var value);
			if (value != item.Value)
			{
				throw new InvalidDataException("Achievement grant did not match expected inventory");
			}
		}
		foreach (KeyValuePair<int, long> item2 in dictionary)
		{
			expected.TryGetValue(item2.Key, out var value2);
			if (value2 != item2.Value)
			{
				throw new InvalidDataException("Achievement changed unrelated inventory");
			}
		}
	}

	private static string RequestCheck(GameState s, JsonObject q, JsonObject state)
	{
		if (S(q?["localRecord"]) != Record(s) || S(q?["localOwner"]) != Owner(s) || N(q?["localRevision"], -1) != N(state["revision"]))
		{
			return "成就数据已更新或存档已切换，请重新打开后领取";
		}
		return null;
	}

	private static JsonObject Claim(GameState s, JsonObject q, bool tier)
	{
		string text = Gate(s);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = Rules(s);
		Observe(s);
		JsonObject jsonObject2 = State(s, jsonObject);
		text = RequestCheck(s, q, jsonObject2);
		if (text != null)
		{
			return Error(text);
		}
		int num = N(q?[tier ? "id" : "qId"]);
		string text2 = K(num);
		JsonObject jsonObject3 = O(jsonObject[tier ? "tiers" : "tasks"]?[text2]);
		if (jsonObject3 == null)
		{
			return Error("该成就条件暂未接入，不能领取");
		}
		JsonObject jsonObject4 = (JsonObject)jsonObject2[tier ? "tiers" : "claimed"];
		if (True(jsonObject4[text2]))
		{
			return Error("本存档已领取此奖励，不能重复领取");
		}
		JsonArray jsonArray = new JsonArray();
		if (!tier)
		{
			if (!True(jsonObject2["done"][text2]) || !Prerequisite(jsonObject3, jsonObject2))
			{
				return Error("成就尚未达成，或前置成就尚未领取");
			}
			int num2 = N(jsonObject["pointRewards"]?[S(jsonObject3["rewardId"])]?["count"]);
			if (num2 < 1)
			{
				throw new InvalidDataException("Missing achievement point reward");
			}
			jsonArray.Add(new JsonObject
			{
				["type"] = "coin",
				["subType"] = "achievementPoints",
				["count"] = num2
			});
			jsonObject4[text2] = true;
			s.info["achievementPoints"] = Points(jsonObject2, jsonObject);
		}
		else
		{
			if (S(jsonObject3["type"]) != "item")
			{
				throw new InvalidDataException("Unsupported achievement tier reward type");
			}
			if (Points(jsonObject2, jsonObject) < N(jsonObject3["achievementPoints"]))
			{
				return Error("成就积分不足，本档尚不能领取该奖励");
			}
			JsonObject props = Table(s, "Prop");
			jsonArray = Rewards(jsonObject3, props);
			Dictionary<int, long> dictionary = Quantities(s.info);
			Dictionary<int, long> dictionary2 = new Dictionary<int, long>(dictionary);
			foreach (JsonObject item in jsonArray)
			{
				Delta(dictionary2, N(item["subType"]), N(item["count"]));
			}
			text = Capacity(s.info, props, dictionary, dictionary2);
			if (text != null)
			{
				return Error(text);
			}
			foreach (JsonObject item2 in jsonArray)
			{
				s.AddGiveToBag(item2);
			}
			VerifyGrant(s.info, dictionary2);
			jsonObject4[text2] = true;
			JsonObject jsonObject7 = O(s.info["achievement"]) ?? new JsonObject();
			jsonObject7["reward"] = jsonObject4.DeepClone();
			if (O(s.info["achievement"]) == null)
			{
				s.info["achievement"] = jsonObject7;
			}
		}
		jsonObject2["revision"] = checked(N(jsonObject2["revision"]) + 1);
		s.Save();
		JsonObject jsonObject8 = Result(s, jsonObject);
		jsonObject8["give"] = jsonArray;
		jsonObject8["consume"] = new JsonArray();
		if (!tier)
		{
			jsonObject8["quest"] = new JsonObject
			{
				["id"] = num,
				["status"] = 3,
				["taskClass"] = 88
			};
			JsonArray jsonArray2 = new JsonArray();
			foreach (KeyValuePair<string, JsonNode> item3 in (JsonObject)jsonObject["tasks"])
			{
				JsonObject jsonObject9 = (JsonObject)item3.Value;
				bool flag = false;
				string[] array = S(jsonObject9["preTaskId"]).Split(';');
				foreach (string text3 in array)
				{
					if (text3 == text2)
					{
						flag = true;
					}
				}
				if (flag && True(jsonObject2["done"][item3.Key]) && !True(jsonObject2["claimed"][item3.Key]) && Prerequisite(jsonObject9, jsonObject2))
				{
					jsonArray2.Add(new JsonObject
					{
						["id"] = N(jsonObject9["id"]),
						["status"] = 2,
						["taskClass"] = 88
					});
				}
			}
			jsonObject8["newQuest"] = jsonArray2;
		}
		return jsonObject8;
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject q)
	{
		lock (s.stateGate)
		{
			switch (route)
			{
			case "scene.questHandler.getLocalAchievement":
			{
				string text = Gate(s);
				if (text != null)
				{
					return Error(text);
				}
				JsonObject rules = Rules(s);
				if (Observe(s))
				{
					s.Save();
				}
				return Result(s, rules);
			}
			case "scene.questHandler.commitQuest":
				if (N(q?["qId"]) < 8800000 || N(q?["qId"]) >= 8900000)
				{
					break;
				}
				goto case "scene.questHandler.commitLocalAchievement";
			case "scene.questHandler.commitLocalAchievement":
				return Claim(s, q, tier: false);
			}
			switch (route)
			{
			case "scene.questHandler.getAchievementReward":
				return Claim(s, q, tier: true);
			case "scene.rankHandler.getRank":
				if (!(S(q?["type"]) == "achieve"))
				{
					break;
				}
				goto case "scene.rankHandler.getMyAchievementRank";
			case "scene.rankHandler.getMyAchievementRank":
				return Error("本地成就暂不提供全服排名");
			}
			JsonObject jsonObject = (JsonObject)s.HandleCoreBeforeLocalAchievement(route, q);
			if (route == "connector.entryHandler.entry" && N(jsonObject?["code"]) == 200 && O(jsonObject?["info"]) != null && Active(s))
			{
				JsonObject rules2 = Rules(s);
				Observe(s);
				JsonObject jsonObject2 = State(s, rules2);
				jsonObject2["revision"] = checked(N(jsonObject2["revision"]) + 1);
				s.Save();
				JsonObject jsonObject3 = Snapshot(s, rules2);
				JsonObject jsonObject4 = (JsonObject)jsonObject["info"];
				jsonObject4["localAchievement"] = jsonObject3;
				jsonObject4["achievementPoints"] = jsonObject3["achievementPoints"].DeepClone();
				jsonObject4.Remove("achieveReward");
				jsonObject4["achievement"] = (s.info["achievement"] ?? new JsonObject { ["reward"] = jsonObject3["achieveReward"].DeepClone() }).DeepClone();
			}
			return jsonObject;
		}
	}
}
