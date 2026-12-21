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
    private (int Slot, string Entity, JsonObject Values)? pendingPetRoll;

    internal void ApplyPetLevelGrowth(JsonObject pet)
    {
        int levels = Math.Clamp(ReadInt(pet,"level",1),1,game.MaxRoleLevel) - 1;
        var common = game.FeatureRow("Common",1);
        var previous = pet["localLevelBonus"] as JsonObject;
        var growth = new JsonObject();
        void Apply(string attribute, string qualification)
        {
            double factor = ReadDouble(common, qualification+"Index", 0);
            int points = Math.Max(0,ReadInt(pet,qualification,0));
            int amount = (int)Math.Floor(levels * points * factor + 1e-8);
            growth[attribute] = amount;
            // Only change the level component. Evolution and passives own their own deltas.
            int delta = amount - ReadInt(previous,attribute,0);
            if (delta == 0) return;
            int old = ReadInt(pet,attribute,0);
            pet[attribute] = old + delta;
            if (attribute == "hpMax")
                pet["hp"] = Math.Clamp(ReadInt(pet,"hp",old)+delta,0,old+delta);
        }
        Apply("hpMax","hpQualification");
        Apply("reHP","reHpQualification");
        Apply("atk","atkQualification");
        Apply("phyDef","defQualification");
        pet["localLevelBonus"] = growth;
    }

    internal void ShareStageExperience(JsonArray give)
    {
        if (game.info["p1"] is not JsonObject owner || owner["equipments"]?["pet"] is not JsonObject pet)
            return;
        int reward = give.OfType<JsonObject>()
            .Where(x => x["type"]?.ToString()=="coin" && x["subType"]?.ToString()=="exp")
            .Sum(x => ReadInt(x,"count",0));
        int cap = Math.Min(game.MaxRoleLevel, ReadInt(owner,"level",1));
        int level = ReadInt(pet,"level",1);
        if (reward <= 0 || level < 1 || level > cap) return;
        reward = (int)Math.Min(int.MaxValue, Math.Ceiling(reward * (1 + BlessingRewards.ItemBonus(game,103,pet:true))));
        long remaining = Math.Max(0,ReadInt(pet,"petEXP",0)) + (long)reward;
        int credited = reward;
        while (true)
        {
            int need = ReadInt(game.FeatureRow("PetEXP",level),"upgradeEXP",0);
            if (need <= 0) return;
            if (remaining < need) break;
            if (level == cap)
            {
                // A pet at its owner's level can fill the current bar.
                credited -= (int)(remaining-need);
                remaining = need;
                break;
            }
            remaining -= need;
            level++;
        }
        if (credited <= 0) return;
        pet["level"] = level;
        pet["petEXP"] = (int)remaining;
        pet["exp"] = (int)remaining;
        game.RecalculatePetFightPower(pet);
        game.SaveActiveRoleLoadout(owner);
        give.Add(new JsonObject { ["type"]="petAttr", ["subType"]="petEXP", ["index"]=0,
            ["count"]=credited, ["pet"]=pet.DeepClone() });
    }

    private JsonObject SelectedPet(JsonObject request) =>
        FindPet(ReadString(request,"entityId",ReadString(request,"petEntityId","")));

    private static JsonArray PetCost(int id, int count=1) =>
        new(new JsonObject { ["type"]="item", ["subType"]=id, ["count"]=count });

    private JsonObject RollPetValues(JsonObject pet, int item)
    {
        var config=game.FeatureRow("Pet",ReadInt(pet,"id",0));
        var values=new JsonObject();
        foreach(string field in ReadString(game.FeatureRow("Prop",item),"attributeV1","").Split(';'))
        {
            bool qualification=field.EndsWith("Qualification",StringComparison.Ordinal);
            string range=qualification ? ReadString(config,field,"")
                : ReadString(config,field+"_reset",ReadString(config,field,""));
            var parts=range.Split(';');
            if(parts.Length!=2 || !int.TryParse(parts[0],out int min) || !int.TryParse(parts[1],out int max) || min>max)
                return null;
            int bonus=qualification ? 0 : ReadInt(pet[field+"Progress"] as JsonObject,"level",0);
            values[field]=Random.Shared.Next(min,max+1)+bonus;
        }
        return values;
    }

    private JsonObject ResetPetAttribute(JsonObject payload,bool confirm)
    {
        if(confirm)
        {
            if(pendingPetRoll is not {} roll || roll.Slot!=game.activeRecordIndex || FindPet(roll.Entity) is not JsonObject target)
                return Error(400,"没有可替换的资质");
            pendingPetRoll=null;
            foreach(var pair in roll.Values) target[pair.Key]=pair.Value.DeepClone();
            SavePetState(target);
            return new JsonObject { ["code"]=200,["pet"]=target.DeepClone() };
        }
        int item=ReadInt(payload,"id",ReadInt(payload,"itemId",0));
        var pet=SelectedPet(payload);
        if(pet==null || item is <101710001 or >101710005 || game.Inventory.Count(item)<1)
            return Error(400,"请选择宠物并检查资质果数量");
        var values=RollPetValues(pet,item);
        if(values==null)return Error(400,"缺少资质配置");
        var attrs=new JsonArray();
        foreach(var pair in values)
            attrs.Add(new JsonObject{["attr"]=pair.Key,["val"]=pair.Value.DeepClone()});
        game.Inventory.Consume(item,1);
        pendingPetRoll=(game.activeRecordIndex,pet["entityId"].ToString(),values);
        game.Save();
        return new JsonObject{["code"]=200,["newAttrs"]=attrs,["consume"]=PetCost(item)};
    }

    internal JsonObject UsePetSupply(JsonObject request,int item)
    {
        var pet=SelectedPet(request);
        if(pet==null)return Error(400,"请选择宠物");
        int count=ReadInt(request,"count",1);
        if(count<1 || count>999 || game.Inventory.Count(item)<count)return Error(400,"道具数量不足");
        if(PetTrainingCatalog.IsTrainingFruit(item) && game.petTrainingCatalog.TryGetFruit(item,out var fruit))
            return UsePetTrainingFruit(pet,fruit);
        if(item is >=101707001 and <=101707006)
        {
            int level=ReadInt(pet,"level",1);
            int owner=ReadInt(game.info["p1"].AsObject(),"level",1);
            int cap=Math.Min(owner,ReadInt(game.FeatureRow("Common",1),"levelMax",168));
            long exp=ReadInt(pet,"petEXP",0);
            int used=0;
            while(used<count && level<cap)
            {
                int gain=item<=101707003 ? ReadInt(game.FeatureRow("Prop",item),"attributeV2",0)
                    : ReadInt(game.FeatureRow("PetExpFeed",owner),"item_"+item,0);
                if(gain<=0)return Error(400,"经验草配置缺失");
                exp+=gain;
                used++;
                while(level<cap)
                {
                    int need=ReadInt(game.FeatureRow("PetEXP",level),"upgradeEXP",0);
                    if(need<=0)return Error(400,"宠物等级配置缺失");
                    if(exp<need)break;
                    exp-=need;
                    level++;
                }
            }
            if(used==0)return Error(400,"宠物已达到当前等级上限");
            count=used;
            pet["level"]=level;
            pet["petEXP"]=level==cap?0:(int)exp;
            pet["exp"]=pet["petEXP"].DeepClone();
        }
        else if(count==1 && (item==101708001 || item is >=101709001 and <=101709004 or >=101710001 and <=101710005))
        {
            var values=RollPetValues(pet,item);
            if(values==null)return Error(400,"宠物属性配置缺失");
            foreach(var pair in values)pet[pair.Key]=pair.Value.DeepClone();
        }
        else return Error(400,"该道具不能直接喂养");
        game.Inventory.Consume(item,count);
        SavePetState(pet);
        return new JsonObject{["code"]=200,["pet"]=pet.DeepClone(),["consume"]=PetCost(item,count)};
    }

    private JsonObject ChangePotential(JsonObject request,bool remove)
    {
        var pet=SelectedPet(request);
        int item=remove?101704002:101704001;
        if(pet==null)return Error(400,"未找到选中的宠物，请重新选择");
        if(game.Inventory.Count(item)<1)return Error(400,remove?"去灵花不足":"明灵花不足");
        var skills=pet["skill"]["passivity"].AsObject();
        var result=new JsonObject{["code"]=200,["consume"]=PetCost(item)};
        if(remove)
        {
            // Flash Number may arrive as a decimal JSON number instead of Int32.
            if(!decimal.TryParse(request["skillId"]?.ToString(), System.Globalization.NumberStyles.Float,
                System.Globalization.CultureInfo.InvariantCulture, out var skill) ||
                skill<=0 || skill>int.MaxValue || decimal.Truncate(skill)!=skill)
                return Error(400,"请选择要遗忘的潜能");
            string key=((int)skill).ToString(System.Globalization.CultureInfo.InvariantCulture);
            int level=ReadInt(skills,key,0);
            if(level<=0)return Error(400,"尚未学习该潜能");
            var vip=game.FeatureRow("VIP",ReadInt(game.info["vip"] as JsonObject,"level",0));
            var refund=ReadString(vip,"petPerksReturnCount","0").Split(';');
            int amount=int.Parse(refund[Math.Min(level,refund.Length-1)]);
            if(amount>0)
            {
                var give=PetCost(101704003,amount);
                game.Rewards.Grant(give[0].AsObject());
                result["give"]=give;
            }
            skills.Remove(key);
        }
        else
        {
            if(skills.Count>=ReadInt(pet,"capacity",0))return Error(400,"潜能槽已满");
            var choices=game.FeatureTable("PetPerks").Where(x=>x.Key.EndsWith("_1",StringComparison.Ordinal))
                .Select(x=>x.Key.Split('_')[0]).Where(id=>!skills.ContainsKey(id))
                .Select(id=>(Id:id,Weight:ReadInt(game.FeatureRow("PetSkill",int.Parse(id)),"weight",0)))
                .Where(x=>x.Weight>0).ToArray();
            if(choices.Length==0)return Error(400,"没有可学习的潜能");
            int roll=Random.Shared.Next(choices.Sum(x=>x.Weight));
            foreach(var option in choices)
                if((roll-=option.Weight)<0){skills[option.Id]=1;break;}
        }
        game.Inventory.Consume(item,1);
        SavePetState(pet);
        result["pet"]=pet.DeepClone();
        return result;
    }

	private JsonObject GetPetFightPower(JsonObject payload)
	{
		string text = ReadString(payload, "entityId", string.Empty);
		if (string.IsNullOrWhiteSpace(text))
		{
			return Error(400, "Missing entityId");
		}
		JsonObject jsonObject = FindPet(text);
		if (jsonObject == null)
		{
			return new JsonObject
			{
				["code"] = 200,
				["entityId"] = text,
				["fightPower"] = 0,
				["pet"] = null
			};
		}
		game.RecalculatePetFightPower(jsonObject);
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["entityId"] = text,
			["fightPower"] = ReadInt(jsonObject, "fightPower", 0),
			["pet"] = jsonObject.DeepClone()
		};
	}

	private JsonObject UsePetTrainingFruit(JsonObject pet, PetTrainingFruit fruit)
	{
		if (game.Inventory.Count(fruit.Id) < 1)
		{
			return Error(500, $"Not enough pet training fruit ({fruit.Id})");
		}
		// PetTrain defines each upgrade by current level and star rating, as in PHTrainView.
		int quality = ReadInt(pet, "quality", 0);
		int Level(string key) => Math.Max(0, ReadInt(pet[key] as JsonObject, "level", 0));
		var eligible = fruit.Rolls.Where(roll =>
			game.petTrainingCatalog.TryGetLevelRequirement(Level(roll.ProgressAttribute), quality, out _)).ToArray();
		if (eligible.Length == 0)
		{
			return Error(400, "当前星级已达培养上限");
		}

		var roll = SelectPetTrainingRoll(eligible);
		string key = roll.ProgressAttribute;
		EnsureObjectOn(pet, key);
		var progress = pet[key].AsObject();
		int start = Level(key);
		int level = start;
		int exp = Math.Max(0, ReadInt(progress, "exp", 0)) + roll.Experience;
		while (game.petTrainingCatalog.TryGetLevelRequirement(level, quality, out var requirement) && exp >= requirement.Experience)
		{
			exp -= requirement.Experience;
			level++;
		}
		progress["level"] = level;
		progress["exp"] = exp;
		if (level > start)
		{
			string attribute = key[..^"Progress".Length];
			pet[attribute] = Math.Max(0, ReadInt(pet, attribute, 0)) + (level - start);
		}
		game.Inventory.Consume(fruit.Id, 1);
		SavePetState(pet);
		return new JsonObject
		{
			["code"] = 200,
			["pet"] = pet.DeepClone(),
			["consume"] = PetCost(fruit.Id),
			["give"] = new JsonArray { BasicAttributeGive(key, roll.Experience) }
		};
	}

	private static int GetPetTrainingTotal(JsonObject pet)
	{
		return Math.Max(0, ReadInt(pet["physicalProgress"]?.AsObject(), "level", 0)) + Math.Max(0, ReadInt(pet["boneProgress"]?.AsObject(), "level", 0)) + Math.Max(0, ReadInt(pet["capacityProgress"]?.AsObject(), "level", 0));
	}

	private static PetTrainingRoll SelectPetTrainingRoll(IReadOnlyList<PetTrainingRoll> rolls)
	{
		int maxValue = rolls.Sum((PetTrainingRoll roll) => Math.Max(1, roll.Weight));
		int num = Random.Shared.Next(maxValue);
		foreach (PetTrainingRoll roll in rolls)
		{
			num -= Math.Max(1, roll.Weight);
			if (num < 0)
			{
				return roll;
			}
		}
		return rolls[rolls.Count - 1];
	}
}
