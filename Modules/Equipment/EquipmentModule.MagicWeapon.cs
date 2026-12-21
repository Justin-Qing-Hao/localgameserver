#nullable enable annotations
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class EquipmentModule
{
	private JsonObject ComposeMagicWeapon(JsonObject payload)
	{
		return RelicLifecycle.Compose(game, payload);
	}

	private JsonObject UpgradeMagicWeapon(JsonObject payload, bool advance)
	{
		return RelicLifecycle.Upgrade(game, payload, advance);
	}

	private JsonObject ResetMagicAttribute(JsonObject payload, bool confirm, bool luckyOnly = false, bool immediate = false)
	{
		string text = ReadString(payload, "entityId", game.pendingMagicWeaponEntityId);
		JsonObject jsonObject = FindMagicWeapon(text);
		if (jsonObject == null)
		{
			return Error(404, "Magic weapon " + text + " was not found");
		}
		JsonObject jsonObject2;
		if (confirm && (game.pendingMagicWeapon == null || game.pendingMagicWeaponEntityId != text))
			return Error(400, "没有待确认的洗练结果");
		if (confirm && ReadInt(payload, "confirm", 1) == 0)
		{
			game.pendingMagicWeapon = null;
			game.pendingMagicWeaponEntityId = string.Empty;
			return new JsonObject { ["code"]=200, ["magicWeapon"]=jsonObject.DeepClone() };
		}
		if (confirm)
		{
			jsonObject2 = game.pendingMagicWeapon.DeepClone().AsObject();
		}
		else
		{
			jsonObject2 = jsonObject.DeepClone().AsObject();
			if (luckyOnly)
			{
				if(ReadInt(payload,"attr",0)==1)
					jsonObject2["growthRate"]=CollectionBonus.NativeRelicCap(game,payload);
				else if(payload["fiveList"] is JsonArray selected && selected.Count==4 &&
					selected.All(x=>int.TryParse(x?.ToString(),out int v)&&v>=1&&v<=5) &&
					selected.Select(x=>x.ToString()).Distinct().Count()==4)
					jsonObject2["fiveElements"]=string.Join(",",selected.Select(x=>x.ToString()));
				else return Error(400,"请选择四种不同祝福");
			}
			else
			{
				jsonObject2["growthRate"] = Math.Min(CollectionBonus.NativeRelicCap(game, payload), Math.Max(1, ReadInt(jsonObject2, "growthRate", 1) + 1));
				jsonObject2["fiveElements"] = CollectionBonus.NativeRelicElements(game, payload);
			}
		}
		RelicLifecycle.Refresh(game,jsonObject2);
		if (confirm || immediate)
		{
			jsonObject.Clear();
			foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
			{
				jsonObject[item.Key] = item.Value?.DeepClone();
			}
			game.pendingMagicWeaponEntityId = string.Empty;
			game.pendingMagicWeapon = null;
			game.SaveActiveRoleLoadout(game.info["p1"]?.AsObject() ?? new JsonObject());
			game.Save();
		}
		else
		{
			game.pendingMagicWeaponEntityId = text;
			game.pendingMagicWeapon = jsonObject2.DeepClone().AsObject();
		}
		return new JsonObject
		{
			["code"] = 200,
			["type"] = ReadInt(payload, "type", 0),
			["newMagicWeapon"] = jsonObject2,
			["magicWeapon"] = (confirm ? jsonObject.DeepClone() : jsonObject2.DeepClone()),
			["consume"] = new JsonArray()
		};
	}

	private JsonObject InlayRune(JsonObject payload)
	{
		string text = ReadString(payload, "entityId", string.Empty);
		string text2 = ReadString(payload, "runeEntityId", string.Empty);
		JsonObject jsonObject = FindMagicWeapon(text);
		if (jsonObject == null)
		{
			return Error(404, "Magic weapon was not found");
		}
		JsonObject jsonObject2 = FindRune(text2);
		if (jsonObject2 == null)
		{
			return Error(404, "Rune was not found");
		}
		int num = Math.Clamp(ReadInt(payload, "i", ReadInt(payload, "index", 0)), 0, 2);
		JsonObject jsonObject3 = (JsonObject)(jsonObject["inlay"] = jsonObject["inlay"]?.AsObject() ?? new JsonObject());
		JsonObject jsonObject4 = jsonObject2.DeepClone().AsObject();
		jsonObject4["part"] = num;
		jsonObject3[num.ToString()] = jsonObject4;
		game.info["bag"]?["rune"]?.AsObject().Remove(text2);
		game.SaveActiveRoleLoadout(game.info["p1"]?.AsObject() ?? new JsonObject());
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["entityId"] = text,
			["runeEntityId"] = text2,
			["index"] = num,
			["magicWeapon"] = jsonObject.DeepClone(),
			["consume"] = new JsonArray()
		};
	}

	private JsonObject UninlayRune(JsonObject payload)
	{
		string text = ReadString(payload, "entityId", string.Empty);
		JsonObject jsonObject = FindMagicWeapon(text);
		if (jsonObject == null)
		{
			return Error(404, "Magic weapon was not found");
		}
		int num = Math.Clamp(ReadInt(payload, "i", ReadInt(payload, "index", 0)), 0, 2);
		JsonObject jsonObject2 = jsonObject["inlay"]?.AsObject();
		JsonObject jsonObject3 = null;
		if (jsonObject2?[num.ToString()] is JsonObject jsonObject4)
		{
			jsonObject3 = jsonObject4.DeepClone().AsObject();
			jsonObject2.Remove(num.ToString());
			AddItemObjectToBag(game.info["bag"].AsObject(), jsonObject3);
		}
		game.SaveActiveRoleLoadout(game.info["p1"]?.AsObject() ?? new JsonObject());
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["entityId"] = text,
			["index"] = num,
			["rune"] = jsonObject3,
			["magicWeapon"] = jsonObject.DeepClone(),
			["consume"] = new JsonArray()
		};
	}

	private JsonObject WashableRune(string key)
	{
		if (string.IsNullOrWhiteSpace(key)) return null;
		if (FindRune(key) is JsonObject loose) return loose;

		JsonObject Inlay(JsonNode weapon)
		{
			if (weapon?["inlay"] is JsonObject sockets)
				foreach (var slot in sockets)
					if (slot.Value is JsonObject rune && ReadString(rune,"entityId","")==key)
						return rune;
			return null;
		}

		foreach (var player in new[]{"p1","p2"})
			if (Inlay(game.info[player]?["equipments"]?["amulet"]) is JsonObject worn) return worn;
		if (game.info["bag"]?["magicWeapon"] is JsonObject weapons)
			foreach (var item in weapons)
				if (Inlay(item.Value) is JsonObject stored) return stored;
		return null;
	}

	private JsonObject ResetRuneAttribute(JsonObject payload, bool confirm)
	{
		string key = ReadString(payload,"entityId",confirm ? game.pendingRuneEntityId : "");
		var rune = WashableRune(key);
		if (rune == null) return Error(400,"找不到该灵符，请重新选择");
		int id = ReadInt(rune,"id",0);
		if (game.ClientTable("Rune")[id.ToString()] is not JsonObject rule) return Error(400,"灵符配置缺失");
		if (confirm)
		{
			if (game.pendingRune == null || game.pendingRuneEntityId != key || ReadInt(game.pendingRune,"id",0)!=id)
				return Error(400,"请先洗练灵符");
			// Only change the rolled attributes, preserving slot and ownership if the rune moved.
			foreach (var attr in rule["attributes"].ToString().Split(';'))
				rune[attr] = game.pendingRune[attr].DeepClone();
			game.pendingRune = null;
			game.pendingRuneEntityId = "";
			if (game.info["p1"] is JsonObject role) game.SaveActiveRoleLoadout(role);
			game.Save();
			var power = GiftHandlerContract.Power(game);
			return new JsonObject { ["code"]=200, ["rune"]=rune.DeepClone(),
				["power"]=power["power"]?.DeepClone(), ["fightPower"]=power["fightPower"]?.DeepClone() };
		}
		int mode = ReadInt(payload,"type",0);
		var daily = WashDay();
		var consume = new JsonArray();
		if (mode==2)
		{
			int used = ReadInt(daily,"runeResetNum",0);
			var vip = game.FeatureRow("VIP",ReadInt(game.info["vip"] as JsonObject,"level",0));
			if (used >= ReadInt(vip,"runeResetNum",0)) return Error(400,"今天免费洗练次数已用完");
			daily["runeResetNum"] = used+1;
		}
		else
		{
			var alt = rule["itemWash"].ToString().Split(',');
			var cost = mode switch {
				0 => rule,
				1 when alt.Length==3 => new JsonObject { ["consume_type"]=alt[0],["consume_subType"]=alt[1],["consume_count"]=alt[2] },
				_ => null
			};
			if (cost == null || !game.CanConsumeConfigured(cost,',',out _)) return Error(400,"灵符洗练材料不足");
			consume = game.ConsumeConfigured(cost,',');
		}
		game.pendingRune = rune.DeepClone().AsObject();
		game.pendingRuneEntityId = key;
		foreach (var pair in DemonTowerHandlerContract.RuneValues(game,id))
			game.pendingRune[pair.Key] = pair.Value.DeepClone();
		game.Save();
		return new JsonObject { ["code"]=200, ["newAttr"]=game.pendingRune.DeepClone(),
			["consume"]=consume, ["everyDaySetting"]=daily.DeepClone() };
	}

	private static JsonObject RuneTicketCost(int n) => new JsonObject {
		["consume_type"]="coin", ["consume_subType"]="ticket", ["consume_count"]=n
	};

	private JsonObject InheritRune(JsonObject payload)
	{
		string key = ReadString(payload,"entityId","");
		var source = FindRune(key);
		var target = FindRune(ReadString(payload,"targetId",""));
		if (source == null || target == null || source == target) return Error(400,"请选择两枚背包灵符");
		var table = game.ClientTable("Rune");
		var from = table[source["id"].ToString()].AsObject();
		var to = table[target["id"].ToString()].AsObject();
		int price = ReadInt(to,"inheritTiket",-1);
		if (price<=0 || ReadInt(from,"part",-1)!=ReadInt(to,"part",-1) ||
			ReadInt(from,"inheritlevel",-1)+1!=ReadInt(to,"inheritlevel",-1))
			return Error(400,"请选择同部位的上一阶灵符");
		if (game.Wallet.Get("ticket")<price) return Error(400,"继承点券不足");
		var attrs = from["attributes"].ToString().Split(';');
		int first = ReadInt(source,attrs[0],0), second = ReadInt(source,attrs[1],0);
		int max = int.Parse(from[attrs[0]].ToString().Split(';')[1]);
		var range = to[attrs[0]].ToString().Split(';').Select(int.Parse).ToArray();
		if (first<=0 || second<=0 || first+second>max) return Error(400,"灵符属性异常");
		double total = Math.Max(range[0],(first+second)/(double)max*range[1]);
		int larger = first>second ? 0 : 1;
		int value = (int)Math.Floor(Math.Max(first,second)/(double)(first+second)*total+0.5);
		target[attrs[larger]]=value;
		target[attrs[1-larger]]=(int)Math.Floor(total-value+0.5);
		game.info["bag"]["rune"].AsObject().Remove(key);
		game.pendingRune=null;
		game.pendingRuneEntityId="";
		var consume = game.ConsumeConfigured(RuneTicketCost(price),',');
		game.Save();
		return new JsonObject { ["code"]=200, ["delId"]=key, ["rune"]=target.DeepClone(), ["consume"]=consume };
	}

	private JsonObject? FindRune(string entityId)
	{
		if (string.IsNullOrWhiteSpace(entityId))
		{
			return null;
		}
		return game.info["bag"]?["rune"]?[entityId]?.AsObject();
	}

	internal JsonObject? FindMagicWeapon(string entityId)
	{
		if (game.info["p1"]?["equipments"]?["amulet"] is JsonObject jsonObject && ReadString(jsonObject, "entityId", string.Empty) == entityId)
		{
			return jsonObject;
		}
		if (game.info["p2"]?["equipments"]?["amulet"] is JsonObject second && ReadString(second,"entityId","")==entityId) return second;
		return game.info["bag"]?["magicWeapon"]?[entityId]?.AsObject();
	}
}
