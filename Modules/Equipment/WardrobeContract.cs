using System;
using System.Linq;
using System.Text.Json.Nodes;

internal static class WardrobeContract
{

	private static string S(JsonNode node)
	{
		return (node == null) ? "" : node.ToString();
	}

	private static int N(JsonNode node, int fallback = -1)
	{
		int result;
		return int.TryParse(S(node), out result) ? result : fallback;
	}

	private static bool Owned(JsonObject info, int id)
	{
		return info["wardRobe"] is JsonObject jsonObject && (string.Equals(S(jsonObject[id.ToString()]), "true", StringComparison.OrdinalIgnoreCase) || S(jsonObject[id.ToString()]) == "1");
	}

	private const string EntrancePart = "wardRobeEntranceEffect";

	private static bool Part(string part) => part is "wardRobeWeapon" or "wardRobeArmor"
		or "wardRobeHelmet" or "wardRobeWing" or "wardRobeTitle" or EntrancePart;

	private static JsonObject Error(string text)
	{
		return new JsonObject
		{
			["code"] = 400,
			["error"] = text,
			["msg"] = text
		};
	}

	private static bool HasPermanentFashion(GameState game, JsonObject player, int id)
	{
		var fashions = game.FeatureTable("Fashion");
		int original = N(fashions[id.ToString()]?["originalFashionId"]);
		if (original <= 0) return false;
		bool Matches(JsonNode item) => item is JsonObject &&
			S(item["expiredTime"]) == "-1" &&
			N(fashions[S(item["id"])]?["originalFashionId"]) == original;
		if (game.info["bag"]?["fashion"] is JsonObject bag && bag.Any(pair => Matches(pair.Value)))
			return true;
		return new[] { "fashionHelmet", "fashionArmor", "fashionWeapon" }
			.Any(slot => Matches(player["equipments"]?[slot]));
	}

	private static JsonObject Activate(GameState game, JsonObject player, JsonObject row, int id)
	{
		var info = game.info;
		if (Owned(info, id)) return Error("该外观已激活");
		if (info["wardRobe"] is not (null or JsonObject)) return Error("衣柜数据异常");
		var consume = new JsonArray();
		int count = N(row["consume_count"], 0);
		if (S(row["type"]) == "entranceEffect")
		{
			// 衣柜表中的 999 个幻化石是占位值，实际条件在登场特效表中。
			if (N(row["openT"]) != 3 || N(row["isMonthLife"]) != 0)
				return Error("该登场特效为上月排行奖励，仅可试穿");
			string[] cost = S(row["openV"]).Split(',');
			if (cost.Length != 3 || cost[0] != "item" || !int.TryParse(cost[1], out int material) ||
				material <= 0 || !int.TryParse(cost[2], out count) || count <= 0)
				return Error("登场特效激活配置无效");
			if (game.GetBagItemCount(material) < count) return Error("需要消耗" + S(row["name"]) + "×" + count);
			game.ConsumeBagItem(material, count);
			consume.Add(new JsonObject { ["type"]="item", ["subType"]=material, ["count"]=count });
		}
		else if (S(row["type"]) == "fashion" && count == -1)
		{
			if (!HasPermanentFashion(game, player, id))
				return Error("需要拥有对应的永久时装");
		}
		else
		{
			int material = N(row["consume_subType"]);
			if (S(row["consume_type"]) != "item" || material <= 0 || count <= 0)
				return Error("衣柜激活材料配置无效");
			if (game.GetBagItemCount(material) < count) return Error("衣柜激活材料不足");
			game.ConsumeBagItem(material, count);
			consume.Add(new JsonObject { ["type"]="item", ["subType"]=material, ["count"]=count });
		}
		info["wardRobe"] ??= new JsonObject();
		info["wardRobe"][id.ToString()] = true;
		game.Save();
		return new JsonObject { ["code"]=200, ["wardRobe"]=info["wardRobe"].DeepClone(), ["consume"]=consume };
	}

	internal static JsonObject TryHandle(GameState state, string route, JsonObject request)
	{
		bool flag = route == "scene.equipHandler.activeWardRobe";
		bool flag2 = route == "scene.characterHandler.putOnEquip";
		bool flag3 = route == "scene.characterHandler.takeOffEquip";
		if (!flag && (!(flag2 | flag3) || S(request["type"]) != "wardrobe"))
			return null;
		JsonObject jsonObject3 = state.info;
		int num = ((request["index"] != null) ? N(request["index"]) : 0);
		if (num < 0 || num > 1)
		{
			return Error("角色位置无效");
		}
		if (!(jsonObject3[(num == 0) ? "p1" : "p2"] is JsonObject jsonObject4) || N(jsonObject4["charId"]) < 2001)
		{
			return Error("此角色不存在");
		}
		string text = S(request["part"]);
		if (!Part(text))
		{
			return Error("衣柜部位无效");
		}
		JsonObject jsonObject5 = jsonObject4["equipments"] as JsonObject;
		int num2 = ((jsonObject5 == null) ? (-1) : N(jsonObject5[text]));
		int num3 = N(request["id"], N(request["entityId"], flag3 ? num2 : (-1)));
		if (request["entityId"] != null && N(request["entityId"]) != num3)
		{
			return Error("衣柜项目不一致");
		}
		bool entrance = text == EntrancePart;
		var table = entrance ? state.ClientTable("EntranceEffect") : state.FeatureTable("WardRobe");
		if (table[num3.ToString()] is not JsonObject jsonObject6 ||
			(entrance ? S(jsonObject6["type"]) != "entranceEffect" || S(jsonObject6["part"]) != "entranceEffect"
			          : S(jsonObject6["wardRobePart"]) != text))
		{
			return Error("衣柜项目或部位不匹配");
		}
		if (!flag && !Owned(jsonObject3, num3))
		{
			return Error("此衣柜项目尚未激活");
		}
		int num4 = N(jsonObject6["roleConditions"], 0);
		string text2 = S(jsonObject4["charId"]);
		int num5 = ((text2.Length > 3) ? (text2[3] - 48) : (-1));
		if (num4 != 0 && num4 != num5)
		{
			return Error("此衣柜项目不适用于当前角色");
		}
		JsonObject jsonObject7 = jsonObject3["p2"] as JsonObject;
		if (N(jsonObject6["isDoublePlayer"], 0) != 0 && (jsonObject7 == null || N(jsonObject7["charId"]) < 2001))
		{
			return Error("此衣柜项目需要双角色存档");
		}
		if (flag) return Activate(state, jsonObject4, jsonObject6, num3);
		if (flag3 && num2 != num3)
		{
			return Error("此部位当前未穿戴该衣柜项目");
		}
		if (jsonObject5 == null)
		{
			jsonObject5 = (JsonObject)(jsonObject4["equipments"] = new JsonObject());
		}
		jsonObject5[text] = (flag2 ? num3 : (-1));
		if (num == 0)
		{
			state.SaveActiveRoleLoadout(jsonObject4);
		}
		state.Save();
		return new JsonObject
		{
			["code"] = 200,
			["id"] = num3,
			["entityId"] = num3,
			["part"] = text,
			["index"] = num,
			["ps"] = num + 1
		};
	}

	internal static void OnEntry(GameState s, JsonObject reply)
	{
		if (reply["info"] is JsonObject info && info["wardRobe"] == null)
		{
			info["wardRobe"] = new JsonObject();
		}
	}
}
