using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

/// <summary>Fairy activation, feeding, evolution, halo and normalisation.</summary>
internal static class FairyContract
{
	internal static JsonObject ActivateFairy(GameState s, JsonObject payload)
	{
		int fairyId = GameState.ReadInt(payload, "fairyId", GameState.ReadInt(payload, "id", 0));
		int index = Math.Clamp(GameState.ReadInt(payload, "index", 0), 0, 1);
		if (!s.fairyCatalog.TryGetDefinition(fairyId, 1, out FairyDefinition definition))
		{
			return GameState.Error(404, $"Fairy {fairyId} is not configured locally");
		}
		JsonObject jsonObject = s.info["bag"]?.AsObject() ?? GameState.CreateBag();
		s.info["bag"] = jsonObject;
		JsonObject jsonObject2 = (JsonObject)(jsonObject["fairy"] = jsonObject["fairy"]?.AsObject() ?? new JsonObject());
		if (jsonObject2.Select((KeyValuePair<string, JsonNode> pair) => pair.Value).OfType<JsonObject>().Any((JsonObject item) => GameState.ReadInt(item, "id", 0) == fairyId && GameState.ReadInt(item, "index", index) == index) || IsFairyEquippedForIndex(s, fairyId, index))
		{
			return GameState.Error(409, "Fairy is already activated");
		}
		FairyEvolveDefinition evolve = s.fairyCatalog.GetEvolve(fairyId, 0);
		if ((object)evolve == null)
		{
			return GameState.Error(404, $"Fairy activation definition {fairyId} is missing");
		}
		List<FairyRequirement> requirements = ParseFairyRequirements(evolve);
		if (!HasFairyRequirements(s, requirements))
		{
			return GameState.Error(500, "Not enough fairy activation materials");
		}
		string text = $"local_fairy_{fairyId}_{Guid.NewGuid():N}";
		JsonObject jsonObject3 = (JsonObject)(jsonObject2[text] = CreateLocalFairy(definition, text, index));
		JsonArray value = ConsumeFairyRequirements(s, requirements);
		s.Save();
		return new JsonObject
		{
			["code"] = 200,
			["fairy"] = jsonObject3.DeepClone(),
			["consume"] = value,
			["give"] = new JsonArray
			{
				new JsonObject
				{
					["type"] = "fairy",
					["subType"] = fairyId,
					["count"] = 1,
					["data"] = jsonObject3.DeepClone(),
					["entityId"] = text
				}
			}
		};
	}
	internal static JsonObject UpgradeFairy(GameState s, JsonObject payload)
	{
		JsonObject jsonObject = FindFairyFromPayload(s, payload);
		if (jsonObject == null)
		{
			return GameState.Error(404, "Fairy was not found");
		}
		int num = GameState.ReadInt(payload, "feedId", GameState.ReadInt(jsonObject, "level", 1));
		if (!s.fairyCatalog.TryGetFeed(num, out FairyFeedDefinition feed))
		{
			return GameState.Error(404, $"Fairy feed definition {num} is missing");
		}
		JsonArray jsonArray = new JsonArray();
		int index=GameState.ReadInt(jsonObject,"index",0);
		int cap=Math.Min(200,GameState.ReadInt(s.info[index==1?"p2":"p1"] as JsonObject,"level",1));
		int current=GameState.ReadInt(jsonObject,"level",1);
		if(current>=cap) return GameState.Error(400,"幻兽已达到当前等级上限");
		var daily=s.info["everyDaySetting"] as JsonObject ?? new JsonObject();
		string counter="feedDayNum_"+index;
		string day=DateTimeOffset.UtcNow.ToOffset(TimeSpan.FromHours(8)).ToString("yyyyMMdd");
		if(s.info["fairyFeedDay"]?.ToString()!=day)
		{
			daily["feedDayNum_0"]=0;
			daily["feedDayNum_1"]=0;
			s.info["fairyFeedDay"]=day;
		}
		s.info["everyDaySetting"]=daily;
		int used=GameState.ReadInt(daily,counter,0);
		if(feed.ConsumeType=="coin")
		{
			if(num!=current) return GameState.Error(400,"幻兽等级已变化");
			int vip=GameState.ReadInt(s.info["vip"] as JsonObject,"level",0);
			int bonus=GameState.ReadInt(s.FeatureTable("VIP")[vip.ToString()] as JsonObject,"freeFairyFeedNum",0);
			int limit=GameState.ReadInt(s.FeatureTable("FairyFeed")[num.ToString()] as JsonObject,"feedDayNum",10);
			if(used>=limit+bonus) return GameState.Error(400,"今日灵魂喂养次数已用完");
		}
		int num2 = Math.Max(0, feed.ConsumeCount);
		if (string.Equals(feed.ConsumeType, "coin", StringComparison.OrdinalIgnoreCase))
		{
			if (s.GetMoney(feed.ConsumeSubType) < num2)
			{
				return GameState.Error(500, "Not enough spirit");
			}
			s.SetMoney(feed.ConsumeSubType, s.GetMoney(feed.ConsumeSubType) - num2);
			jsonArray.Add(new JsonObject
			{
				["type"] = "coin",
				["subType"] = feed.ConsumeSubType,
				["count"] = num2
			});
		}
		else
		{
			if (!int.TryParse(feed.ConsumeSubType, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) || result <= 0)
			{
				return GameState.Error(400, "Invalid fairy feed item");
			}
			if (s.GetBagItemCount(result) < num2)
			{
				return GameState.Error(500, "Not enough fairy feed item");
			}
			s.ConsumeBagItem(result, num2);
			jsonArray.Add(new JsonObject
			{
				["type"] = feed.ConsumeType,
				["subType"] = feed.ConsumeSubType,
				["count"] = num2
			});
		}
		int i = Math.Max(1, GameState.ReadInt(jsonObject, "level", 1));
		int num3 = cap;
		int num4 = Math.Max(0, GameState.ReadInt(jsonObject, "exp", 0));
		bool crit=Random.Shared.NextDouble()<feed.CritRate;
		int num5=feed.ExpAdd*(crit?2:1);
		if(feed.ConsumeType=="coin") daily[counter]=used+1;
		for (num4 += num5; i < num3 && num4 >= s.fairyCatalog.GetExpMax(i); i++)
		{
			num4 -= s.fairyCatalog.GetExpMax(i);
		}
		jsonObject["level"] = i;
		jsonObject["exp"] = num4;
		jsonObject["expMax"] = s.fairyCatalog.GetExpMax(i);
		SaveFairyState(s, jsonObject);
		return new JsonObject
		{
			["code"] = 200,
			["fairy"] = jsonObject.DeepClone(),
			["addExp"] = num5,
			["critRate"] = crit,
			["everyDaySetting"] = daily.DeepClone(),
			["feedId"] = num,
			["consume"] = jsonArray,
			["give"] = new JsonArray()
		};
	}
	internal static JsonObject EvolveFairy(GameState s, JsonObject payload)
	{
		JsonObject jsonObject = FindFairyFromPayload(s, payload);
		if (jsonObject == null)
		{
			return GameState.Error(404, "Fairy was not found");
		}
		int num = GameState.ReadInt(jsonObject, "id", 0);
		int num2 = Math.Max(1, GameState.ReadInt(jsonObject, "step", 1));
		FairyEvolveDefinition evolve = s.fairyCatalog.GetEvolve(num, num2);
		if ((object)evolve == null)
		{
			return GameState.Error(400, "Fairy has reached its maximum stage");
		}
		if (Math.Max(1, GameState.ReadInt(s.info["p1"]?.AsObject(), "level", 1)) < evolve.EvolveLevel)
		{
			return GameState.Error(500, "Character level is too low for fairy evolution");
		}
		List<FairyRequirement> requirements = ParseFairyRequirements(evolve);
		if (!HasFairyRequirements(s, requirements))
		{
			return GameState.Error(500, "Not enough fairy evolution materials");
		}
		if (!s.fairyCatalog.TryGetDefinition(num, num2 + 1, out FairyDefinition definition))
		{
			return GameState.Error(404, $"Fairy stage {num}_{num2 + 1} is missing");
		}
		string entityId = GameState.ReadString(jsonObject, "entityId", $"local_fairy_{num}_{Guid.NewGuid():N}");
		int index = GameState.ReadInt(jsonObject, "index", 0);
		int num3 = GameState.ReadInt(jsonObject, "level", 1);
		int num4 = GameState.ReadInt(jsonObject, "exp", 0);
		int num5 = GameState.ReadInt(jsonObject, "haloLevel", 0);
		JsonNode value = jsonObject["train"]?.DeepClone() ?? CreateFairyTrain();
		JsonObject jsonObject2 = CreateLocalFairy(definition, entityId, index);
		jsonObject2["level"] = num3;
		jsonObject2["exp"] = num4;
		jsonObject2["expMax"] = s.fairyCatalog.GetExpMax(num3);
		jsonObject2["haloLevel"] = num5;
		jsonObject2["train"] = value;
		ReplaceFairy(jsonObject, jsonObject2);
		JsonArray value2 = ConsumeFairyRequirements(s, requirements);
		SaveFairyState(s, jsonObject2);
		return new JsonObject
		{
			["code"] = 200,
			["fairy"] = jsonObject2.DeepClone(),
			["consume"] = value2,
			["give"] = new JsonArray()
		};
	}
	internal static JsonObject TrainFairy(GameState s, JsonObject payload, int operation)
	{
		JsonObject jsonObject = FindFairyFromPayload(s, payload);
		if (jsonObject == null)
		{
			return GameState.Error(404, "Fairy was not found");
		}
		if (!s.fairyCatalog.TryGetTrain(GameState.ReadInt(jsonObject,"step",1),out var limits))
			return GameState.Error(400,"未找到培养配置");
		var helper = s.fairyCatalog.TrainHelper;
		var train = jsonObject["train"] as JsonObject ?? CreateFairyTrain();
		var changes = new JsonObject();
		string[] attrs = { "atk","critical","hit","lucky" };
		string attr = GameState.ReadString(payload,"attr","");
		bool random = operation == -1;
		if (!random && (!attrs.Contains(attr) || operation is not (0 or 1))) return GameState.Error(400,"培养参数错误");
		int material = random ? helper.SubTypeRandom : helper.SubTypeFix(operation);
		int cost = random ? helper.CountRandom : helper.CountFix(operation);
		if (cost<=0 || s.GetBagItemCount(material)<cost) return GameState.Error(400,"培养材料不足");
		int Value(string name) => GameState.ReadInt(train,name,0)+GameState.ReadInt(changes,name,0);
		int remaining = limits.TrainMax - FairyTrainTotal(train);
		if (random)
		{
			for (int i=0;i<Math.Min(remaining,helper.AttributeRandom);i++)
			{
				var available = attrs.Where(name=>Value(name)<limits.Cap(name)).ToArray();
				if (available.Length==0) break;
				string key = available[Random.Shared.Next(available.Length)];
				changes[key] = GameState.ReadInt(changes,key,0)+1;
			}
		}
		else
		{
			int delta = operation==1 ? -Math.Min(helper.AttributeFix,Value(attr))
				: Math.Max(0,Math.Min(helper.AttributeFix,Math.Min(remaining,limits.Cap(attr)-Value(attr))));
			if (delta!=0) changes[attr]=delta;
		}
		if (changes.Count==0) return GameState.Error(400,"培养已达限制");
		s.ConsumeBagItem(material,cost);
		foreach (var pair in changes) train[pair.Key]=Value(pair.Key);
		jsonObject["train"]=train;
		SaveFairyState(s,jsonObject);
		return new JsonObject { ["code"]=200, ["fairy"]=jsonObject.DeepClone(), ["attrAdd"]=changes,
			["consume"]=new JsonArray(new JsonObject { ["type"]="item",["subType"]=material,["count"]=cost }),
			["give"]=new JsonArray() };
	}
	internal static JsonObject UpgradeFairyHalo(GameState s, JsonObject payload)
	{
		JsonObject jsonObject = FindFairyFromPayload(s, payload);
		if (jsonObject == null)
		{
			return GameState.Error(404, "Fairy was not found");
		}
		int id = GameState.ReadInt(jsonObject, "id", 0);
		int num = Math.Max(1, GameState.ReadInt(jsonObject, "haloLevel", 0) + 1);
		FairyHaloDefinition halo = s.fairyCatalog.GetHalo(id, num);
		if ((object)halo == null)
		{
			return GameState.Error(400, "Fairy halo has reached its maximum level");
		}
		if (FairyTrainTotal(jsonObject["train"]?.AsObject() ?? CreateFairyTrain()) < halo.TrainMax)
		{
			return GameState.Error(500, "Fairy training total is too low");
		}
		List<FairyRequirement> requirements = ParseFairyRequirements(halo);
		if (!HasFairyRequirements(s, requirements))
		{
			return GameState.Error(500, "Not enough fairy halo materials");
		}
		JsonArray value = ConsumeFairyRequirements(s, requirements);
		jsonObject["haloLevel"] = num;
		var power = GiftHandlerContract.Power(s);
		SaveFairyState(s, jsonObject);
		power["fairy"] = jsonObject.DeepClone();
		power["consume"] = value;
		power["give"] = new JsonArray();
		return power;
	}
	internal static JsonObject? FindFairyFromPayload(GameState s, JsonObject payload)
	{
		string text = GameState.ReadString(payload, "entityId", string.Empty);
		if (string.IsNullOrWhiteSpace(text))
		{
			return null;
		}
		return FindFairy(s, text);
	}
	internal static bool IsFairyEquippedForIndex(GameState s, int fairyId, int index)
	{
		JsonObject jsonObject = s.info["p1"]?["equipments"]?["fairy"]?.AsObject();
		if (jsonObject != null && GameState.ReadInt(jsonObject, "id", 0) == fairyId)
		{
			return GameState.ReadInt(jsonObject, "index", index) == index;
		}
		return false;
	}
	internal static JsonObject? FindFairy(GameState s, string entityId)
	{
		if (string.IsNullOrWhiteSpace(entityId))
		{
			return null;
		}
		if (s.info["p1"]?["equipments"]?["fairy"] is JsonObject jsonObject && GameState.ReadString(jsonObject, "entityId", string.Empty) == entityId)
		{
			return jsonObject;
		}
		return s.info["bag"]?["fairy"]?[entityId]?.AsObject();
	}
	internal static void SaveFairyState(GameState s, JsonObject fairy)
	{
		if (s.info["p1"]?["equipments"]?["fairy"] is JsonObject obj && GameState.ReadString(obj, "entityId", string.Empty) == GameState.ReadString(fairy, "entityId", string.Empty))
		{
			s.SaveActiveRoleLoadout(s.info["p1"].AsObject());
		}
		s.Save();
	}
	internal static void ReplaceFairy(JsonObject target, JsonObject source)
	{
		target.Clear();
		foreach (KeyValuePair<string, JsonNode> item in source)
		{
			target[item.Key] = item.Value?.DeepClone();
		}
	}
	internal static JsonObject CreateFairyTrain()
	{
		return new JsonObject
		{
			["atk"] = 0,
			["critical"] = 0,
			["hit"] = 0,
			["lucky"] = 0
		};
	}
	internal static int FairyTrainTotal(JsonObject train)
	{
		return GameState.ReadInt(train, "atk", 0) + GameState.ReadInt(train, "critical", 0) + GameState.ReadInt(train, "hit", 0) + GameState.ReadInt(train, "lucky", 0);
	}
	internal static JsonArray ConsumeFairyRequirements(GameState s, IReadOnlyList<FairyRequirement> requirements)
	{
		JsonArray jsonArray = new JsonArray();
		foreach (FairyRequirement requirement in requirements)
		{
			s.ConsumeBagItem(requirement.Id, requirement.Count);
			jsonArray.Add(new JsonObject
			{
				["type"] = "item",
				["subType"] = requirement.Id,
				["count"] = requirement.Count
			});
		}
		return jsonArray;
	}
	internal static bool HasFairyRequirements(GameState s, IReadOnlyList<FairyRequirement> requirements)
	{
		return requirements.All((FairyRequirement requirement) => s.GetBagItemCount(requirement.Id) >= requirement.Count);
	}
	internal static List<FairyRequirement> ParseFairyRequirements(FairyEvolveDefinition definition)
	{
		return ParseFairyRequirements(definition.ConsumeSubType, definition.ConsumeCount);
	}
	internal static List<FairyRequirement> ParseFairyRequirements(FairyHaloDefinition definition)
	{
		return ParseFairyRequirements(definition.ConsumeSubType, definition.ConsumeCount);
	}
	internal static List<FairyRequirement> ParseFairyRequirements(string subTypes, string counts)
	{
		string[] array = subTypes.Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
		string[] array2 = counts.Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
		List<FairyRequirement> list = new List<FairyRequirement>();
		for (int i = 0; i < array.Length; i++)
		{
			if (int.TryParse(array[i], NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) && result > 0)
			{
				int num = ((i < array2.Length && int.TryParse(array2[i], NumberStyles.Integer, CultureInfo.InvariantCulture, out var result2)) ? result2 : 0);
				if (num > 0)
				{
					list.Add(new FairyRequirement(result, num));
				}
			}
		}
		return list;
	}
	internal static JsonObject CreateLocalFairy(FairyDefinition definition, string entityId, int index)
	{
		JsonObject value = CreateFairyTrain();
		return new JsonObject
		{
			["id"] = definition.OriginalId,
			["entityId"] = entityId,
			["type"] = "fairy",
			["part"] = "fairy",
			["index"] = index,
			["count"] = 1,
			["step"] = definition.Step,
			["name"] = definition.Name,
			["resourceId"] = definition.ResourceId,
			["quality"] = definition.Quality,
			["level"] = 1,
			["exp"] = 0,
			["expMax"] = 22,
			["haloLevel"] = 0,
			["atk"] = definition.Atk,
			["critical"] = definition.Critical,
			["hit"] = definition.Hit,
			["lucky"] = definition.Lucky,
			["skills"] = definition.Skills,
			["train"] = value,
			["inlay"] = new JsonObject(),
			["gemHole"] = new JsonObject()
		};
	}
	internal static void NormalizeFairyState(GameState s)
	{
		JsonObject jsonObject = s.info["bag"]?.AsObject() ?? GameState.CreateBag();
		s.info["bag"] = jsonObject;
		JsonObject jsonObject2 = (JsonObject)(jsonObject["fairy"] = jsonObject["fairy"]?.AsObject() ?? new JsonObject());
		KeyValuePair<string, JsonNode>[] array = jsonObject2.ToArray();
		for (int i = 0; i < array.Length; i++)
		{
			KeyValuePair<string, JsonNode> keyValuePair = array[i];
			if (!(keyValuePair.Value is JsonObject jsonObject3))
			{
				jsonObject2.Remove(keyValuePair.Key);
				continue;
			}
			int id = GameState.ReadInt(jsonObject3, "id", 0);
			int step = Math.Max(1, GameState.ReadInt(jsonObject3, "step", 1));
			if (s.fairyCatalog.TryGetDefinition(id, step, out FairyDefinition definition))
			{
				s.EnsureFairyFields(jsonObject3, definition, keyValuePair.Key);
			}
		}
	}
}
