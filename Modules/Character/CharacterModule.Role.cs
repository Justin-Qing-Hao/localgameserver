#nullable enable annotations
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class CharacterModule
{
	private static JsonObject CreateTitleItem(JsonObject configured, string entityId, int status, int equipPNum)
	{
		JsonObject jsonObject = configured.DeepClone().AsObject();
		jsonObject["id"] = ReadInt(configured, "id", 0);
		jsonObject["entityId"] = entityId;
		jsonObject["type"] = ReadString(configured, "type", "title");
		jsonObject["part"] = ReadString(configured, "part", "title");
		jsonObject["index"] = 0;
		jsonObject["count"] = 1;
		jsonObject["status"] = status;
		jsonObject["equipPNum"] = equipPNum;
		return jsonObject;
	}

	private JsonObject? FindTitleById(int id)
	{
		if (id <= 0 || !(game.info["bag"]?["title"] is JsonObject source))
		{
			return null;
		}
		return source.Select((KeyValuePair<string, JsonNode> pair) => pair.Value).OfType<JsonObject>().FirstOrDefault((JsonObject item) => ReadInt(item, "id", 0) == id);
	}

	private static JsonObject? FindPlayerByNumber(JsonObject info, int pNum)
	{
		if (pNum == 2 && info["p2"] is JsonObject result)
		{
			return result;
		}
		return info["p1"]?.AsObject();
	}

	private JsonObject SetShowTitle(JsonObject payload)
	{
		int index = ReadInt(payload,"index",0), show = ReadInt(payload,"show",-1);
		if (index is < 0 or > 1 || show is < 0 or > 1 || game.info[index == 0 ? "p1" : "p2"] is not JsonObject role)
			return Error(400,"称号显示参数错误");
		role["showTitle"] = show;
		game.SaveActiveRoleLoadout(role);
		game.Save();
		return new JsonObject { ["code"]=200, ["show"]=show, ["index"]=index };
	}

	private JsonObject ActivateTitle(JsonObject payload)
	{
		int id = ReadInt(payload,"titleId",ReadInt(payload,"id",0));
		if (!game.titleCatalog.TryGet(id,out var row)) return Error(404,"称号不存在");
		var rule = game.titleCatalog.Rule(id);
		if (ReadInt(rule,"isDoublePlayer",0) == 1 && ReadInt(game.info["p2"] as JsonObject,"charId",0) <= 0)
			return Error(400,"该称号需要双人角色");
		var bag = game.info["bag"].AsObject();
		var titles = bag["title"] as JsonObject ?? new JsonObject();
		int series = ReadInt(row,"series",0);
		bool SameSeries(JsonObject item) => item != null && game.titleCatalog.TryGet(ReadInt(item,"id",0),out var cfg)
			&& ReadInt(cfg,"series",0) == series;
		var owned = titles.Select(x=>x.Value).OfType<JsonObject>().FirstOrDefault(SameSeries);
		foreach (string key in new[]{"p1","p2"})
			if (game.info[key]?["equipments"]?["title"] is JsonObject equipped && SameSeries(equipped)) owned = equipped;
		int previous = ReadInt(owned,"id",0);
		int expected = owned == null ? ReadInt(rule,"originalId",0) : ReadInt(game.titleCatalog.Rule(previous),"nextTitleId",-1);
		if (expected != id) return Error(400,"请按顺序激活或升级称号");

		int requirement = ReadInt(rule,"openSubType",0), count = ReadInt(rule,"openCount",0);
		var consume = new JsonArray();
		switch (ReadString(rule,"openType",""))
		{
			case "itemId":
				if (count <= 0 || requirement <= 0 || game.Inventory.Count(requirement) < count)
					return Error(400,"称号材料不足");
				game.Inventory.Consume(requirement,count);
				consume.Add(new JsonObject { ["type"]="item", ["subType"]=requirement, ["count"]=count });
				break;
			case "dungeonId":
				if (game.info["dungeon"] is not JsonArray levels || !levels.OfType<JsonObject>().Any(x=>
					ReadInt(x,"id",0)==requirement && ReadInt(x,"passNum",0)>0))
					return Error(400,"未通关指定关卡");
				break;
			case "vip":
				if (ReadInt(game.info["vip"] as JsonObject,"level",0)<requirement) return Error(400,"VIP等级不足");
				break;
			default: return Error(400,"未知称号条件");
		}

		string entity = ReadString(owned,"entityId",$"local_title_{id}");
		var title = CreateTitleItem(row,entity,-1,0);
		if (owned == null)
		{
			if (bag["title"] == null) bag["title"] = titles;
			titles[entity] = title;
		}
		else
		{
			// Keep the entity and its slot when upgrading an equipped title.
			void Upgrade(JsonObject item)
			{
				if (item == null || ReadString(item,"entityId","") != entity) return;
				foreach (var field in row) item[field.Key] = field.Value?.DeepClone();
			}
			foreach (var entry in titles) Upgrade(entry.Value as JsonObject);
			foreach (string key in new[]{"p1","p2"}) Upgrade(game.info[key]?["equipments"]?["title"] as JsonObject);
			if (game.info["roleLoadouts"] is JsonObject roles)
				foreach (var role in roles) Upgrade(role.Value?["equipments"]?["title"] as JsonObject);
			title = owned;
		}
		var result = GiftHandlerContract.Power(game);
		result["id"] = id;
		result["pNum"] = Math.Clamp(ReadInt(payload,"pNum",1),1,2);
		result["title"] = title.DeepClone();
		result["buffs"] = game.info["buffs"]?.DeepClone() ?? new JsonArray();
		result["consume"] = consume;
		result["give"] = new JsonArray(new JsonObject { ["type"]="title", ["subType"]=id,
			["count"]=1, ["entityId"]=entity, ["data"]=title.DeepClone() });
		game.Save();
		return result;
	}

	private JsonObject EquipTitle(JsonObject payload)
	{
		int num = ReadInt(payload, "id", 0);
		int num2 = Math.Clamp(ReadInt(payload, "pNum", 1), 1, 2);
		JsonObject jsonObject = FindTitleById(num);
		JsonObject jsonObject2 = FindPlayerByNumber(game.info, num2);
		if (jsonObject == null || jsonObject2 == null)
		{
			return Error(404, $"Title {num} is not active");
		}
		JsonObject jsonObject3 = (JsonObject)(jsonObject2["equipments"] = jsonObject2["equipments"]?.AsObject() ?? new JsonObject());
		bool flag = ReadInt(payload, "unEquip", 0) == 1;
		JsonObject jsonObject4 = new JsonObject
		{
			["code"] = 200,
			["id"] = num,
			["pNum"] = num2,
			["status"] = (flag ? 1 : 0),
			["buffs"] = game.info["buffs"]?.DeepClone() ?? new JsonArray()
		};
		if (flag)
		{
			if (jsonObject3["title"] is JsonObject obj)
			{
				int num3 = ReadInt(obj, "id", 0);
				if (num3 > 0 && num3 != num)
				{
					JsonObject jsonObject5 = FindTitleById(num3);
					if (jsonObject5 != null)
					{
						jsonObject5["status"] = -1;
						jsonObject5["equipPNum"] = 0;
					}
					jsonObject4["oldTitleId"] = num3;
				}
			}
			jsonObject["status"] = 1;
			jsonObject["equipPNum"] = num2;
			jsonObject3["title"] = jsonObject.DeepClone();
			jsonObject4["equipTitle"] = jsonObject.DeepClone();
		}
		else
		{
			if (jsonObject3["title"] is JsonObject obj2)
			{
				int id = ReadInt(obj2, "id", 0);
				JsonObject jsonObject6 = FindTitleById(id);
				if (jsonObject6 != null)
				{
					jsonObject6["status"] = -1;
					jsonObject6["equipPNum"] = 0;
				}
			}
			jsonObject["status"] = -1;
			jsonObject["equipPNum"] = 0;
			jsonObject3["title"] = -1;
		}
		jsonObject4["title"] = jsonObject.DeepClone();
		game.SaveActiveRoleLoadout(jsonObject2);
		game.Save();
		return jsonObject4;
	}
	private JsonObject GetPower()
	{
		return BuildPowerResponse();
	}

	private JsonObject GetAtkPoint(JsonObject payload)
	{
		return BuildPowerResponse();
	}

	private JsonObject BuildPowerResponse()
	{
		return GiftHandlerContract.Power(game);
	}


    private JsonObject ChangeSecretSkill(JsonObject request, bool upgrade)
    {
        int index = ReadInt(request,"index",0);
        string id = ReadInt(request,"secretId",0).ToString();
        if (index is <0 or >1 || game.info["p"+(index+1)] is not JsonObject role ||
            game.ClientTable("SecretSkill")[id] is not JsonObject cfg)
            return Error(400,"请选择角色和秘籍");
        string skill = cfg["bindSkillId"].ToString();
        if (ReadInt(role["skill"] as JsonObject,skill,0)<=0)
            return Error(400,"请先学习对应技能");
        var book = role["secretSkill"]?[skill]?[id] as JsonObject;
        int level = ReadInt(book,"level",0);
        var consume = new JsonArray();
        if (upgrade)
        {
            if (level>=ReadInt(cfg,"levelMax",0)) return Error(400,"秘籍已满级");
            string costId = cfg["consumeId"].ToString().Split(';')[level];
            if (game.ClientTable("ConsumeConfig")[costId] is not JsonObject cost ||
                !game.CanConsumeConfigured(cost,',',out _)) return Error(400,"秘籍材料不足");
            var next = new JsonObject { ["id"]=id, ["level"]=level+1, ["equip"]=ReadInt(book,"equip",0) };
            foreach (string suffix in new[]{"","2","3"})
            {
                string key = cfg["attributeT"+suffix].ToString();
                string value = cfg["attributeV"+suffix].ToString().Split(';')[level+1];
                next[key] = double.Parse(value,CultureInfo.InvariantCulture);
            }
            consume = game.ConsumeConfigured(cost,',');
            EnsureObjectOn(role,"secretSkill");
            EnsureObjectOn(role["secretSkill"].AsObject(),skill);
            role["secretSkill"][skill][id]=next;
        }
        else
        {
            int equip = ReadInt(request,"type",-1);
            if (level<=0 || equip is <0 or >1) return Error(400,"请先激活秘籍");
            if (equip==1 && ReadInt(book,"equip",0)==0 &&
                role["secretSkill"][skill].AsObject().Count(x=>ReadInt(x.Value as JsonObject,"equip",0)==1)>=3)
                return Error(400,"每个技能最多装备三个秘籍");
            book["equip"]=equip;
        }
        var score = GiftHandlerContract.Power(game);
        game.Save();
        return new JsonObject { ["code"]=200, ["consume"]=consume, ["secretSkill"]=role["secretSkill"].DeepClone(),
            ["power"]=score["power"].DeepClone(), ["fightPower"]=score["p"+(index+1)].DeepClone() };
    }
}
