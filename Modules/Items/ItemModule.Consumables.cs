#nullable enable annotations
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class ItemModule
{
	private JsonObject UseItem(JsonObject payload)
	{
		return GiftNicknameContract.Use(game, payload);
	}

	private JsonObject SellItem(JsonObject payload)
	{
		if (payload?["type"]?.ToString() == "item" && payload["id"] != null)
            return SellStack(payload);
        return EquipmentSales.Sell(game, payload);
	}

    private JsonObject SellStack(JsonObject request)
    {
        if (!int.TryParse(request["id"]?.ToString(), out int id) ||
       !int.TryParse(request["count"]?.ToString(), out int count) || count <= 0 ||
       game.Inventory.Count(id) < count) return Error(400, "出售数量无效或物品不足");
        var prop = game.FeatureRow("Prop", id);
        if (prop == null || ReadInt(prop, "isSell", 0) != 1 || !decimal.TryParse(prop["price"]?.ToString(), System.Globalization.NumberStyles.Float, System.Globalization.CultureInfo.InvariantCulture, out var price) || price < 0 || price > int.MaxValue || price != decimal.Truncate(price))
            return Error(400, "该道具不可出售");
        long amount = count * (long)price;
        if (amount > MaxExactSpirit - game.SpiritBalance) return Error(400,"灵魂余额将超过上限，未出售");
        long balance = game.SpiritBalance + amount;
        game.Inventory.Consume(id, count);
        game.StoreSpirit(balance);
        game.Save();
        return new JsonObject
        {
            ["code"] = 200,
            ["type"] = "item",
            ["id"] = id.ToString(),
            ["count"] = count,
            ["consume"] = new JsonArray(new JsonObject { ["type"] = "item", ["subType"] = id, ["count"] = count }),
            ["give"] = new JsonArray(new JsonObject { ["type"] = "coin", ["subType"] = "spirit", ["count"] = amount })
        };
    }

    private JsonObject HatchEgg(JsonObject prop, int id, int count, int index)
    {
        if(count!=1) return Error(400,"请一次使用一个宠物蛋");
        var bag=game.info["bag"].AsObject();
        var pets=bag["pet"].AsObject();
        if(pets.Count>=ReadInt(bag,"petBagMax",500)) return Error(400,"宠物背包空间不足");
        var eggTable = game.Config.Client("PetEggs");
        string key=ReadString(prop,"attributeV1","");
        if(eggTable[key] is not JsonObject egg ||
           !game.petDefinitions.TryGetValue(ReadInt(egg,"petId",0),out var seed))
            return Error(400,"宠物蛋配置缺失");
        string entity=Guid.NewGuid().ToString("N");
        var pet=new JsonObject { ["level"]=1 };
        game.MergePetDefaults(pet,seed,entity,0);
        foreach(string field in new[]{"hpQualification","reHpQualification","atkQualification",
            "defQualification","physical","bone","capacity"})
        {
            var range=egg[field].ToString().Split(';').Select(int.Parse).ToArray();
            pet[field]=Random.Shared.Next(range[0],range[^1]+1);
        }
        var sexes=egg["sex"].ToString().Split(';');
        int sex=int.Parse(sexes.Length==1 || Random.Shared.Next(100)<int.Parse(egg["sexProbability"].ToString().Split(';')[0])
            ? sexes[0] : sexes[1]);
        pet["sex"]=sex;
        void Skills(string slot,string ids,string probabilities)
        {
            var skills=new JsonObject();
            var names=egg[ids].ToString().Split(';');
            var rates=egg[probabilities].ToString().Split(';');
            for(int i=0;i<Math.Min(names.Length,rates.Length);i++)
                if(names[i]!="-1" && Random.Shared.NextDouble()<double.Parse(rates[i],System.Globalization.CultureInfo.InvariantCulture))
                    skills[names[i]]=1;
            pet["skill"][slot]=skills;
        }
        Skills("pet","petSkillIds","firstPetSkillProbability");
        Skills("horse","horseSkillIds","firstHorseSkillProbability");
        game.NormalizePetMountFields(pet,false);
        string description=$"{seed.Quality}星·{seed.Name}【{(sex==1?"雄":"雌")}】";
        var result=new JsonObject {
            ["code"]=200,["id"]=id,["index"]=index,["count"]=1,
            ["give"]=new JsonArray(new JsonObject{["type"]="petEgg",["subType"]=int.Parse(key),
                ["count"]=1,["data"]=pet.DeepClone()}),
            ["consume"]=new JsonArray(new JsonObject{["type"]="item",["subType"]=id,["count"]=1}),
            ["isDirectShow"]=true,["texts"]=new JsonArray("获得宠物:"+description)
        };
        game.Inventory.Consume(id,1);
        pets[entity]=pet;
        game.Save();
        return result;
    }
    internal JsonObject OpenConsumable(JsonObject request,JsonObject prop,JsonObject player,int id,int count,int index)
    {
        if(game.Inventory.Count(id)<count) return Error(400,"物品不足");
        string kind=prop["attributeT1"].ToString(), mode=prop["attributeT2"].ToString();
        if(kind=="buffSceneId" && mode=="direct")
        {
            int buff=ReadInt(prop,"attributeV1",0);
            if(count!=1 || ReadInt(prop,"attributeV2",0)!=1 || buff<=0 ||
               !BlessingRewards.ApplyItem(game,buff))
                return Error(400,"祝福配置无效，未扣除道具");
            game.Inventory.Consume(id,1);
            game.Save();
            return new JsonObject {
                ["code"]=200,["id"]=id,["index"]=index,["count"]=1,
                ["consume"]=new JsonArray(new JsonObject{["type"]="item",["subType"]=id,["count"]=1}),
                ["give"]=new JsonArray(new JsonObject{["type"]="buff",["subType"]=buff,
                    ["count"]=1,["data"]=game.info["buffs"].DeepClone()})
            };
        }
        if(kind=="petEgg" && mode=="direct") return HatchEgg(prop,id,count,index);
        if (mode=="file" && kind=="coin" && ReadString(prop,"attributeV1","")=="exp" &&
            ReadString(prop,"attributeV2","")=="EXP" && ReadString(prop,"attributeV3","")=="item_"+id)
        {
            int level=ReadInt(player,"level",1);
            if (level>=game.MaxRoleLevel) return Error(400,"角色已满级");
            int amount=ReadInt(game.FeatureRow("EXP",level),"item_"+id,0);
            if (amount<=0 || count!=1) return Error(400,"当前等级无法使用该经验药水");
            game.Inventory.Consume(id,1);
            game.AddRoleExperience(player,amount);
            if (index==0)
            {
                game.SaveActiveRoleLoadout(player);
                game.UpdateActiveRecordSummary(player);
            }
            game.Save();
            return new JsonObject { ["code"]=200,["id"]=id,["index"]=index,["count"]=1,
                ["give"]=new JsonArray(new JsonObject{["type"]="coin",["subType"]="exp",["count"]=amount}),
                ["consume"]=new JsonArray(new JsonObject{["type"]="item",["subType"]=id,["count"]=1}) };
        }
        var ids=prop["attributeV1"].ToString().Split(';');
        var values=prop["attributeV2"].ToString().Split(';');
        var rewards=new Dictionary<(string type,string key),int>();
        void Add(string type,string key,int quantity)
        {
            if(quantity<=0 || string.IsNullOrEmpty(key)) throw new InvalidDataException();
            rewards[(type,key)]=checked(rewards.GetValueOrDefault((type,key))+quantity);
        }
        void Resolve(string key,int n)
        {
            if(kind!="rewardId"){Add(kind,key,n);return;}
            var row=game.FeatureRow("Reward",int.Parse(key));
            if(row==null)
            {
                var clientBoxRewards = game.Config.Client("Reward");
                row=clientBoxRewards[key]?.AsObject() ?? throw new InvalidDataException();
            }
            var types=row["type"].ToString().Split(';');
            var keys=row["subType"].ToString().Split(';');
            var amounts=row["count"].ToString().Split(';');
            if(types.Length!=keys.Length||types.Length!=amounts.Length)throw new InvalidDataException();
            for(int i=0;i<types.Length;i++)
            {
                var parts=keys[i].Split(',');
                var nums=amounts[i].Split(',');
                if(parts.Length!=nums.Length)throw new InvalidDataException();
                for(int j=0;j<parts.Length;j++) Add(types[i],parts[j],checked(n*int.Parse(nums[j])));
            }
        }
        try
        {
            switch(mode)
            {
                case "userChoose":
                    if(!int.TryParse(request["userChoose"]?.ToString(),out int choice)||choice<0||choice>=ids.Length)
                        return Error(400,"请选择有效的奖励");
                    Resolve(ids[choice],count);
                    break;
                case "profession":
                    int role=ReadInt(player,"charId",0)%10;
                    if(role<1||role>ids.Length)return Error(400,"该礼包没有当前角色的奖励");
                    Resolve(ids[role-1],count);
                    break;
                case "weight":
                    var weights=values.Select(int.Parse).ToArray();
                    int total=weights.Sum();
                    if(weights.Length!=ids.Length||total<=0||weights.Any(x=>x<0))throw new InvalidDataException();
                    for(int n=0;n<count;n++)
                    {
                        int roll=Random.Shared.Next(total);
                        for(int i=0;i<ids.Length;i++)
                            if((roll-=weights[i])<0){Resolve(ids[i],1);break;}
                    }
                    break;
                case "direct":
                    if(values.Length!=ids.Length)throw new InvalidDataException();
                    for(int i=0;i<ids.Length;i++) Resolve(ids[i],checked(count*int.Parse(values[i])));
                    break;
                default:return Error(400,"该道具需要在对应界面使用");
            }
        }
        catch(Exception e) when(e is FormatException or OverflowException or InvalidDataException)
        {return Error(400,"礼包奖励配置不完整，未扣除道具");}

        var bag=game.info["bag"].AsObject();
        var slots=new Dictionary<string,int>();
        foreach(var ((type,key),quantity) in rewards)
        {
            if(type=="coin")continue;
            if(!int.TryParse(key,out int sub)||sub<=0)return Error(400,"奖励编号无效");
            string bucket=BagKeyForType(type);
            if(type=="item")
            {
                var item=game.FeatureRow("Prop",sub);
                if(item==null)return Error(400,"缺少奖励道具配置 "+key);
                if(game.Inventory.Count(sub)>0)continue;
                bucket=ReadInt(item,"isConsume",0)==1?"consumables":"item";
            }
            else if(type is not ("equipment" or "fashion" or "formationFlag" or "rune" or "feather" or "petElf"))
                return Error(400,"暂不支持此奖励类型 "+type);
            slots[bucket]=checked(slots.GetValueOrDefault(bucket)+(type=="item"?1:quantity));
        }
        foreach(var (bucket,needed) in slots)
        {
            int used=(bag[bucket] as JsonObject)?.Count??0;
            if(bucket is "item" or "consumables")
            {
                int category=bucket=="consumables"?1:0;
                used=bag["item"].AsObject().Count(x=>x.Value is JsonObject item &&
                    ReadInt(game.FeatureRow("Prop",ReadInt(item,"id",0)),"isConsume",0)==category);
                if(game.Inventory.Count(id)==count&&ReadInt(prop,"isConsume",0)==category)used--;
            }
            if(needed>ReadInt(bag,bucket+"BagMax",500)-used)return Error(400,"背包空间不足");
        }
        var give=new JsonArray();
        game.Inventory.Consume(id,count);
        foreach(var ((type,key),quantity) in rewards)
        {
            if(type=="coin")
            {
                if(key=="sweepEnergy")
                {
                    game.Stages.RefreshStageDay();
                    game.info["sweepEnergy"]=checked(ReadInt(game.info,"sweepEnergy",0)+quantity);
                }
                else game.Rewards.GrantCoin(key,quantity);
                give.Add(new JsonObject{["type"]=type,["subType"]=key,["count"]=quantity});
                continue;
            }
            int sub=int.Parse(key), before=game.Inventory.Count(sub);
            int step=type=="item"?quantity:1;
            for(int j=0;j<quantity;j+=step)
            {
                var entry=new JsonObject{["type"]=type,["subType"]=sub,["count"]=step};
                game.Rewards.Grant(entry);
                give.Add(entry);
            }
            if(type=="item"&&game.Inventory.Count(sub)!=checked(before+quantity))throw new InvalidDataException("Gift grant mismatch");
        }
        game.Save();
        return new JsonObject{["code"]=200,["id"]=id,["index"]=index,["count"]=count,["give"]=give,
            ["consume"]=new JsonArray(new JsonObject{["type"]="item",["subType"]=id,["count"]=count})};
    }
}
