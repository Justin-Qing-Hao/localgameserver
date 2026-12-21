#nullable enable annotations
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class PetModule
{
	internal JsonObject CaptureConfiguredPet(JsonObject P_0)
	{
		int num = ReadInt(P_0, "petId", ReadInt(P_0, "id", 170111101));
		if (!game.petDefinitions.TryGetValue(num, out PetSeed value))
		{
			return Error(404, $"Pet {num} is not configured locally");
		}
		string text = $"local_pet_{value.Id}_{Guid.NewGuid():N}";
		JsonObject jsonObject = game.CreateLocalPet(value, text, -1);
		game.info["bag"]["pet"].AsObject()[text] = jsonObject;
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["pet"] = jsonObject.DeepClone(),
			["entityId"] = text,
			["consume"] = new JsonArray()
		};
	}

	private bool HasPetFormTarget(PetRelation relation)
	{
		if (relation.SwitchId <= 0 || !game.petRelations.ContainsKey(relation.SwitchId))
		{
			if (relation.HetiId > 0)
			{
				return game.petRelations.ContainsKey(relation.HetiId);
			}
			return false;
		}
		return true;
	}

	private static bool IsFusionForm(PetRelation relation)
	{
		if (relation.Type == 2)
		{
			return relation.HetiId > 0;
		}
		return false;
	}

	internal JsonObject? FindPet(string entityId)
	{
		if (game.info["p1"]?["equipments"]?["pet"] is JsonObject jsonObject && ReadString(jsonObject, "entityId", string.Empty) == entityId)
		{
			return jsonObject;
		}
		return game.info["bag"]?["pet"]?[entityId]?.AsObject();
	}

	private JsonObject PetSkillResponse(JsonObject pet, int skillId, int level, JsonObject payload)
	{
		return new JsonObject
		{
			["code"] = 200,
			["pet"] = pet.DeepClone(),
			["skillId"] = skillId,
			["level"] = level,
			["entityId"] = ReadString(pet, "entityId", string.Empty),
			["consume"] = new JsonArray(),
			["give"] = new JsonArray()
		};
	}

	private JsonObject? FindPetFromPayload(JsonObject payload)
	{
		string text = ReadString(payload, "petEntityId", ReadString(payload, "entityId", string.Empty));
		if (!string.IsNullOrWhiteSpace(text))
		{
			JsonObject jsonObject = FindPet(text);
			if (jsonObject != null)
			{
				return jsonObject;
			}
		}
		int id = ReadInt(payload, "petId", ReadInt(payload, "id", 0));
		if (id <= 0 || !(game.info["bag"]?["pet"] is JsonObject source))
		{
			return null;
		}
		return source.Select((KeyValuePair<string, JsonNode> pair) => pair.Value).OfType<JsonObject>().FirstOrDefault((JsonObject p) => ReadInt(p, "id", 0) == id);
	}

	internal void SavePetState(JsonObject pet)
	{
		game.RecalculatePetFightPower(pet);
		if (ReadInt(pet, "fightStatus", -1) >= 0)
		{
			JsonObject jsonObject = game.info["p1"]?.AsObject();
			if (jsonObject != null)
			{
				game.SaveActiveRoleLoadout(jsonObject);
			}
		}
		game.Save();
	}
	private JsonObject PutOnPetEquip(JsonObject payload)
	{
		string text = ReadString(payload, "petEntityId", string.Empty);
		string text2 = ReadString(payload, "entityId", string.Empty);
		string text3 = ReadString(payload, "type", "equipment");
		int num = Math.Clamp(ReadInt(payload, "index", 0), 0, 1);
		if (string.IsNullOrWhiteSpace(text) || string.IsNullOrWhiteSpace(text2))
		{
			return Error(400, "Missing petEntityId or entityId");
		}
		JsonObject jsonObject = FindPet(text);
		if (jsonObject == null)
		{
			return Error(404, "Pet " + text + " was not found");
		}
		JsonObject jsonObject2 = (JsonObject)(jsonObject["equipments"] = jsonObject["equipments"]?.AsObject() ?? new JsonObject());
		JsonObject jsonObject3 = FindEquippedItem(jsonObject2, text2);
		if (jsonObject3 != null)
		{
			return new JsonObject
			{
				["code"] = 200,
				["petEntityId"] = text,
				["equipEntityId"] = text2,
				["type"] = text3,
				["index"] = num,
				["equip"] = jsonObject3.DeepClone()
			};
		}
		JsonObject jsonObject4 = game.info["bag"]?.AsObject() ?? CreateBag();
		game.info["bag"] = jsonObject4;
		JsonObject jsonObject5 = FindBagItem(jsonObject4, text2, text3, out string bagKey);
		if (jsonObject5 == null)
		{
			return Error(404, "Pet equipment " + text2 + " was not found");
		}
		if(IsPetSoul(jsonObject5)) return Error(400,"请在灵宠装备的封魂页使用魂魄");
		string propertyName = ReadString(jsonObject5, "part", PartForType(text3));
		JsonObject jsonObject6 = new JsonObject
		{
			["code"] = 200,
			["petEntityId"] = text,
			["equipEntityId"] = text2,
			["type"] = text3,
			["index"] = num
		};
		if (jsonObject2[propertyName] is JsonObject jsonObject7)
		{
			string text4 = ReadString(jsonObject7, "entityId", string.Empty);
			if (!string.IsNullOrWhiteSpace(text4))
			{
				jsonObject6["oldEntityId"] = text4;
				AddItemObjectToBag(jsonObject4, jsonObject7.DeepClone().AsObject());
			}
		}
		jsonObject4[bagKey]?.AsObject().Remove(text2);
		JsonObject jsonObject8 = jsonObject5.DeepClone().AsObject();
		jsonObject8["fightStatus"] = -1;
		jsonObject2[propertyName] = jsonObject8;
		jsonObject6["equip"] = jsonObject8.DeepClone();
		game.RecalculatePetFightPower(jsonObject);
		if (ReadInt(jsonObject, "fightStatus", -1) >= 0)
		{
			game.SaveActiveRoleLoadout(game.info["p1"]?.AsObject() ?? new JsonObject());
		}
		game.Save();
		return jsonObject6;
	}

	private JsonObject TakeOffPetEquip(JsonObject payload)
	{
		string text = ReadString(payload, "petEntityId", string.Empty);
		string text2 = ReadString(payload, "type", "equipment");
		string text3 = ReadString(payload, "part", PartForType(text2));
		int num = Math.Clamp(ReadInt(payload, "index", 0), 0, 1);
		if (string.IsNullOrWhiteSpace(text))
		{
			return Error(400, "Missing petEntityId");
		}
		JsonObject jsonObject = FindPet(text);
		JsonObject jsonObject2 = jsonObject?["equipments"]?.AsObject();
		if (!(jsonObject2?[text3] is JsonObject jsonObject3))
		{
			return Error(404, "Nothing equipped in pet part " + text3);
		}
		string text4 = ReadString(jsonObject3, "entityId", string.Empty);
		jsonObject2.Remove(text3);
		jsonObject3["fightStatus"] = -1;
		JsonObject jsonObject4 = game.info["bag"]?.AsObject() ?? CreateBag();
		game.info["bag"] = jsonObject4;
		AddItemObjectToBag(jsonObject4, jsonObject3.DeepClone().AsObject());
		game.RecalculatePetFightPower(jsonObject);
		if (ReadInt(jsonObject, "fightStatus", -1) >= 0)
		{
			game.SaveActiveRoleLoadout(game.info["p1"]?.AsObject() ?? new JsonObject());
		}
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["petEntityId"] = text,
			["type"] = text2,
			["index"] = num,
			["entityId"] = text4
		};
	}

	private JsonObject SwitchPetForm(JsonObject payload)
	{
		string text = ReadString(payload, "entityId", ReadString(payload, "petEntityId", string.Empty));
		JsonObject jsonObject = (string.IsNullOrWhiteSpace(text) ? FindPetFromPayload(payload) : FindPet(text));
		if (jsonObject == null)
		{
			return Error(404, "Pet " + text + " was not found");
		}
		int num = ReadInt(payload, "petId", ReadInt(payload, "id", 0));
		if (num <= 0)
		{
			return Error(400, "Missing target petId");
		}
		if (!game.petRelations.TryGetValue(num, out PetRelation value))
		{
			return Error(404, $"Pet form {num} is not configured locally");
		}
		int num2 = ReadInt(jsonObject, "id", 0);
		game.petRelations.TryGetValue(num2, out PetRelation value2);
		if (IsFusionForm(value))
			return Error(400,"请在副本中蓄满无双后按Z合体");
		if (ReadInt(jsonObject,"switchAble",0)==0 && value2?.Type==1)
			return Error(400,"请先使用驯灵鞭激活坐骑形态");
		if (num2 != num && ((object)value2 == null || (value2.SwitchId != num && value2.HetiId != num)) && value.SwitchId != num2 && value.HetiId != num2)
		{
			return Error(409, $"Pet form {num} is not linked to {num2}");
		}
		JsonObject jsonObject2 = game.info["p1"]?["equipments"]?["pet"]?.AsObject();
		bool num3 = jsonObject2 != null && ReadString(jsonObject2, "entityId", string.Empty) == ReadString(jsonObject, "entityId", text);
		jsonObject["id"] = value.Id;
		jsonObject["charId"] = value.Id;
		if (value.Type > 0)
		{
			jsonObject["type"] = value.Type;
		}
		if (!string.IsNullOrWhiteSpace(value.Name))
		{
			jsonObject["name"] = value.Name;
		}
		if (value.ResourceId > 0)
		{
			jsonObject["resourceId"] = value.ResourceId;
		}
		if (value.Roost >= 0)
		{
			jsonObject["roost"] = value.Roost;
		}
		jsonObject["_isHeTi"] = IsFusionForm(value);
		jsonObject["isInHeti"] = IsFusionForm(value);
		jsonObject["switchAble"] = 1;
		if (num3)
		{
			jsonObject["fightStatus"] = 0;
		}
		game.RecalculatePetFightPower(jsonObject);
		if (num3)
		{
			game.SaveActiveRoleLoadout(game.info["p1"]?.AsObject() ?? new JsonObject());
		}
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["pet"] = jsonObject.DeepClone(),
			["entityId"] = ReadString(jsonObject, "entityId", text),
			["petId"] = value.Id,
			["switchId"] = value.SwitchId,
			["hetiId"] = value.HetiId,
			["isInHeti"] = IsFusionForm(value),
			["_isHeTi"] = IsFusionForm(value)
		};
	}

	private JsonObject SetPetFightStatus(JsonObject payload, bool fight)
	{
		string text = ReadString(payload, "entityId", ReadString(payload, "petEntityId", string.Empty));
		JsonObject jsonObject = (string.IsNullOrWhiteSpace(text) ? FindPetFromPayload(payload) : FindPet(text));
		if (jsonObject == null)
		{
			return Error(404, "Pet " + text + " was not found");
		}
		text = ReadString(jsonObject, "entityId", text);
		if (string.IsNullOrWhiteSpace(text))
		{
			return Error(400, "Missing pet entityId");
		}
		JsonObject jsonObject2 = game.info["bag"]?.AsObject() ?? CreateBag();
		game.info["bag"] = jsonObject2;
		JsonObject jsonObject3 = (JsonObject)(jsonObject2["pet"] = jsonObject2["pet"]?.AsObject() ?? new JsonObject());
		JsonObject jsonObject4 = game.info["p1"]?.AsObject() ?? new JsonObject();
		game.info["p1"] = jsonObject4;
		JsonObject jsonObject5 = (JsonObject)(jsonObject4["equipments"] = jsonObject4["equipments"]?.AsObject() ?? new JsonObject());
		JsonObject jsonObject6 = jsonObject5["pet"]?.AsObject();
		if (fight)
		{
			if (jsonObject6 != null && ReadString(jsonObject6, "entityId", string.Empty) != text)
			{
				jsonObject6["fightStatus"] = -1;
				jsonObject3[ReadString(jsonObject6, "entityId", string.Empty)] = jsonObject6.DeepClone();
			}
			jsonObject3.Remove(text);
			jsonObject["fightStatus"] = 0;
			jsonObject5["pet"] = jsonObject;
		}
		else
		{
			jsonObject["fightStatus"] = -1;
			if (jsonObject6 != null && ReadString(jsonObject6, "entityId", string.Empty) == text)
			{
				jsonObject5.Remove("pet");
				jsonObject3[text] = jsonObject;
			}
		}
		game.NormalizePetMountState();
		if (jsonObject5["pet"] is JsonObject)
		{
			game.SaveActiveRoleLoadout(jsonObject4);
		}
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["entityId"] = text,
			["status"] = (fight ? 1 : 0),
			["pet"] = jsonObject.DeepClone()
		};
	}

	private JsonObject ChangePetName(JsonObject payload)
	{
		JsonObject jsonObject = FindPetFromPayload(payload);
		if (jsonObject == null)
		{
			return Error(404, "Pet was not found");
		}
		string text = ReadString(payload, "name", ReadString(payload, "nickName", "本地灵宠"));
		if (string.IsNullOrWhiteSpace(text))
		{
			return Error(400, "Pet name is empty");
		}
		jsonObject["name"] = text.Substring(0, Math.Min(text.Length, 12));
		jsonObject["nickName"] = jsonObject["name"]?.DeepClone();
		SavePetState(jsonObject);
		return new JsonObject
		{
			["code"] = 200,
			["pet"] = jsonObject.DeepClone(),
			["entityId"] = ReadString(jsonObject, "entityId", string.Empty)
		};
	}

	private JsonObject FreePet(JsonObject payload)
	{
		string text = ReadString(payload, "entityId", string.Empty);
		if (string.IsNullOrWhiteSpace(text))
		{
			return Error(400, "Missing entityId");
		}
		JsonObject jsonObject = game.info["p1"]?.AsObject();
		JsonObject jsonObject2 = jsonObject?["equipments"]?["pet"]?.AsObject();
		if (jsonObject2 != null && ReadString(jsonObject2, "entityId", string.Empty) == text)
		{
			JsonObject jsonObject3 = game.info["bag"]?["pet"]?.AsObject() ?? new JsonObject();
			if (jsonObject3.Count > 0)
			{
				JsonObject jsonObject4 = jsonObject3.First().Value?.AsObject();
				if (jsonObject4 != null)
				{
					jsonObject3.Remove(ReadString(jsonObject4, "entityId", string.Empty));
					jsonObject4["fightStatus"] = 1;
					jsonObject["equipments"]["pet"] = jsonObject4;
				}
			}
			else
			{
				jsonObject?["equipments"]?.AsObject().Remove("pet");
			}
		}
		game.info["bag"]?["pet"]?.AsObject().Remove(text);
		game.SaveActiveRoleLoadout(jsonObject ?? new JsonObject());
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["entityId"] = text,
			["pet"] = jsonObject?["equipments"]?["pet"]?.DeepClone()
		};
	}

	internal void SyncPetBonuses(JsonObject entered)
	{
		bool changed=false;
		void Sync(JsonObject pet, JsonObject client)
		{
			if(pet==null) return;
			if(pet["skill"]?["aoyi"] is JsonObject legacy)
			{
				var cfg=PetRule("Pet",pet["id"].ToString());
				foreach(var form in new[]{cfg,PetRule("Pet",ReadInt(cfg,"switchId",0).ToString())})
				{
					int id=ReadInt(form,"aoyiSkill",-1);
					if(id<=0 || ReadInt(legacy,id.ToString(),0)<1) continue;
					string mode=ReadInt(form,"type",1)==2?"horse":"pet";
					pet["aoyiSkill"]??=new JsonObject();
					pet["aoyiSkill"][mode]??=new JsonObject();
					pet["aoyiSkill"][mode][id.ToString()]??=1;
					legacy.Remove(id.ToString());
					changed=true;
				}
				if(legacy.Count==0) pet["skill"].AsObject().Remove("aoyi");
				if(client!=null) client["skill"]=pet["skill"].DeepClone();
			}
			game.RecalculatePetFightPower(pet);
			if(client==null) return;
			client["aoyiSkill"]=pet["aoyiSkill"]?.DeepClone();
			client["fightPower"]=pet["fightPower"].DeepClone();
		}
		foreach(string p in new[]{"p1","p2"})
			Sync(game.info[p]?["equipments"]?["pet"] as JsonObject,entered[p]?["equipments"]?["pet"] as JsonObject);
		if(game.info["bag"]?["pet"] is JsonObject pets)
			foreach(var pair in pets) Sync(pair.Value as JsonObject,entered["bag"]?["pet"]?[pair.Key] as JsonObject);
		if(changed) game.Save();
	}

	private JsonObject StudyPetSkill(JsonObject payload, string bucket)
	{
		if(bucket=="aoyi")
		{
			var pet=SelectedPet(payload);
			if(pet==null) return Error(400,"请选择灵宠");
			int skill=ReadInt(payload,"skillId",0);
			var cfg=PetRule("Pet",pet["id"].ToString());
			var rule=PetRule("PetAoyiSkill",pet["id"]+"_"+skill);
			if(skill<=0 || ReadInt(cfg,"aoyiSkill",0)!=skill || rule==null) return Error(400,"奥义与当前形态不匹配");
			string mode=ReadInt(cfg,"type",1)==2?"horse":"pet";
			if(GetPetTrainingTotal(pet)<ReadInt(rule,"trainMax",0)) return Error(400,"额外总培养值不足");
			int item=ReadInt(rule,"consume_subType",0), count=ReadInt(rule,"consume_count",0);
			if(ReadInt(pet["aoyiSkill"]?[mode] as JsonObject,skill.ToString(),0)>0) return Error(400,"奥义已解锁");
			if(item<=0 || count<=0 || game.Inventory.Count(item)<count) return Error(400,"奥义解锁材料不足");
			game.Inventory.Consume(item,count);
			pet["aoyiSkill"]??=new JsonObject();
			pet["aoyiSkill"][mode]??=new JsonObject();
			pet["aoyiSkill"][mode][skill.ToString()]=1;
			SavePetState(pet);
			return new JsonObject{["code"]=200,["skillId"]=skill,["pet"]=pet.DeepClone(),["consume"]=PetCost(item,count)};
		}
		JsonObject jsonObject = FindPetFromPayload(payload);
		if (jsonObject == null)
		{
			return Error(404, "Pet was not found");
		}
		int num = ReadInt(payload, "skillId", ReadInt(payload, "id", 0));
		if (num <= 0)
		{
			return Error(400, "Missing pet skillId");
		}
		JsonObject jsonObject2 = (JsonObject)(jsonObject["skill"] = jsonObject["skill"]?.AsObject() ?? new JsonObject());
		JsonObject jsonObject3 = (JsonObject)(jsonObject2[bucket] = jsonObject2[bucket]?.AsObject() ?? new JsonObject());
		jsonObject3[num.ToString()] = Math.Max(1, ReadInt(jsonObject3, num.ToString(), 0));
		SavePetState(jsonObject);
		return PetSkillResponse(jsonObject, num, jsonObject3[num.ToString()].GetValue<int>(), payload);
	}

	internal JsonObject UpgradePetSkill(JsonObject payload, string bucket)
	{
		return EconomySafety.UpgradePetSkill(game, payload, bucket);
	}

	private JsonObject EnablePetSwitch(JsonObject payload)
	{
		var pet = SelectedPet(payload);
		if (pet == null) return Error(400,"请选择宠物");
		int id = ReadInt(pet,"id",0);
		var row = game.FeatureRow("PetSwitch",id);
		if (row==null || !game.petRelations.TryGetValue(id,out var rel) || !HasPetFormTarget(rel))
			return Error(400,"当前形态无法驯养");
		if (ReadInt(pet,"switchAble",0)!=0) return Error(400,"已激活坐骑形态");
		if (ReadInt(pet,"level",0)<ReadInt(row,"level",1)) return Error(400,"宠物等级不足");
		int material=ReadInt(row,"consume_subType",0), count=ReadInt(row,"consume_count",0);
		if (material<=0 || count<=0 || game.Inventory.Count(material)<count) return Error(400,"驯灵鞭不足");
		game.Inventory.Consume(material,count);
		pet["switchAble"]=1;
		SavePetState(pet);
		return new JsonObject { ["code"]=200,["pet"]=pet.DeepClone(),["consume"]=PetCost(material,count) };
	}

	private JsonObject EvolvePet(JsonObject payload)
	{
		var pet=SelectedPet(payload);
		if (pet==null) return Error(400,"请选择宠物");
		int id=ReadInt(pet,"id",0);
		var row=game.FeatureRow("PetEvolve",ReadInt(payload,"id",0));
		if (row==null || ReadInt(row,"petId",0)!=id ||
			!game.petDefinitions.TryGetValue(ReadInt(row,"targetId",0),out var target) ||
			!game.petRelations.TryGetValue(target.Id,out var form) || !game.petDefinitions.TryGetValue(id,out var source))
			return Error(400,"当前形态无法进行此进化");
		if (ReadInt(pet,"level",0)<ReadInt(row,"evolveLevel",1)) return Error(400,"宠物等级不足");
		if (GetPetTrainingTotal(pet)<ReadInt(row,"trainMax",0)) return Error(400,"天赋总培养不足");
		if (!game.CanConsumeConfigured(row,',',out _)) return Error(400,"进化材料不足");
		var next=pet.DeepClone().AsObject();
		foreach (var (slot,map) in new[]{("pet","devPetSkillId"),("horse","devHorseSkillId")})
		{
			if (next["skill"]?[slot] is not JsonObject skills) continue;
			foreach (string spec in ReadString(row,map,"").Split(';'))
			{
				var ids=spec.Split("->");
				if (ids.Length!=2 || skills[ids[0]]==null) continue;
				int level=ReadInt(skills,ids[0],1);
				skills.Remove(ids[0]);
				skills[ids[1]]=Math.Max(level,ReadInt(skills,ids[1],0));
			}
		}
		next["id"]=target.Id;
		next["charId"]=target.Id;
		next["type"]=form.Type;
		next["resourceId"]=form.ResourceId;
		next["roost"]=form.Roost;
		next["name"]=target.Name;
		next["grow"]=target.Grow;
		next["quality"]=target.Quality;
		next["hpMax"]=ReadInt(pet,"hpMax",source.HpMax)+target.HpMax-source.HpMax;
		next["hp"]=next["hpMax"].DeepClone();
		next["atk"]=ReadInt(pet,"atk",source.Atk)+target.Atk-source.Atk;
		next["phyDef"]=ReadInt(pet,"phyDef",source.PhyDef)+target.PhyDef-source.PhyDef;
		next["reHP"]=ReadInt(pet,"reHP",source.ReHp)+target.ReHp-source.ReHp;
		var consume=game.ConsumeConfigured(row,',');
		pet.Clear();
		foreach(var pair in next) pet[pair.Key]=pair.Value?.DeepClone();
		SavePetState(pet);
		return new JsonObject { ["code"]=200,["pet"]=pet.DeepClone(),["consume"]=consume };
	}

	private JsonObject ChangePetFacade(JsonObject payload, string operation)
	{
		JsonObject jsonObject = FindPetFromPayload(payload);
		if (jsonObject == null)
		{
			return Error(404, "Pet was not found");
		}
		if (operation == "show")
		{
			jsonObject["showFace"] = ReadInt(payload, "show", 1);
		}
		else if (operation == "use")
		{
			jsonObject["facadeId"] = ReadInt(payload, "facadeId", ReadInt(payload, "id", -1));
		}
		else
		{
			jsonObject["facadeId"] = ReadInt(payload, "facadeId", ReadInt(payload, "id", -1));
		}
		SavePetState(jsonObject);
		return new JsonObject
		{
			["code"] = 200,
			["pet"] = jsonObject.DeepClone(),
			["entityId"] = ReadString(jsonObject, "entityId", string.Empty),
			["show"] = ReadInt(jsonObject, "showFace", 1)
		};
	}

	private JsonObject ChangePetSex(JsonObject payload)
	{
		JsonObject jsonObject = FindPetFromPayload(payload);
		if (jsonObject == null)
		{
			return Error(404, "Pet was not found");
		}
		jsonObject["sex"] = ((ReadInt(jsonObject, "sex", 1) != 1) ? 1 : 2);
		SavePetState(jsonObject);
		return new JsonObject
		{
			["code"] = 200,
			["pet"] = jsonObject.DeepClone(),
			["consume"] = new JsonArray()
		};
	}

	private JsonObject CapturePet(JsonObject payload)
	{
		return StarCaptureContract.Capture(game, payload);
	}
}
