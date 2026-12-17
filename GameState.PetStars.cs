using System;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
    private JsonObject PetRule(string table,string key) => ClientTable(table)[key] as JsonObject;

    internal JsonObject ClientTable(string table)
    {
        string cache="client/"+table;
        if(!featureTables.TryGetValue(cache,out var rows))
        {
            rows=JsonNode.Parse(File.ReadAllText(Path.Combine(featureConfigRoot,"cg1_20261214_1_newConfig",table+".json"))).AsObject();
            featureTables[cache]=rows;
        }
        return rows;
    }

    private JsonObject SystemRebirth(JsonObject request)
    {
        var pet=FindPet(ReadString(request,"petEntityId",""));
        if(pet==null)return Error(400,"请选择灵宠");
        int id=ReadInt(pet,"id",0);
        if(!petDefinitions.TryGetValue(id,out var source))return Error(400,"灵宠配置缺失");
        if(source.Quality>=6)return Error(400,"灵宠已达到六星");
        var mate=PetRule("PetRecommend",ReadString(request,"recommendId",""));
        var partner=mate==null?null:PetRule("PetLib",ReadString(mate,"petLibId",""));
        if(partner==null || ReadInt(partner,"sex",0)+ReadInt(pet,"sex",0)!=3)
            return Error(400,"请选择异性的系统配对灵宠");
        int other=ReadInt(mate,"petId",0);
        var rule=PetRule("PetQualityUp",$"{id}_{other}")??PetRule("PetQualityUp",$"{other}_{id}");
        if(rule==null || !petDefinitions.TryGetValue(ReadInt(rule,"targetPetId",0),out var target)
            || target.Quality!=source.Quality+1 || !petRelations.TryGetValue(target.Id,out var form))
            return Error(400,"该组合无法升星");
        if(ReadInt(pet,"level",1)<ReadInt(rule,"petLevel",1))return Error(400,"灵宠等级不足");
        if(!CanConsumeConfigured(rule,',',out _) || !CanConsumeConfigured(mate,',',out _))
            return Error(400,"转生石或配对礼券不足");
        var cost=ConsumeConfigured(rule,',');
        foreach(var row in ConsumeConfigured(mate,',')) cost.Add(row.DeepClone());
        pet["id"]=target.Id;
        pet["charId"]=target.Id;
        pet["name"]=target.Name;
        pet["resourceId"]=form.ResourceId;
        pet["quality"]=target.Quality;
        pet["grow"]=target.Grow;
        foreach(var (key,prior,next) in new[]{("hpMax",source.HpMax,target.HpMax),("atk",source.Atk,target.Atk),
            ("phyDef",source.PhyDef,target.PhyDef),("reHP",source.ReHp,target.ReHp)})
            pet[key]=ReadInt(pet,key,prior)+next-prior;
        pet["hp"]=pet["hpMax"].DeepClone();
        if(pet["equipments"]?["petElf"] is JsonObject elf)
            pet["equipments"]["petElf"]=MarketplaceSpecialGrant.PreparedElf(this,elf,pet);
        SavePetState(pet);
        return new JsonObject{["code"]=200,["pet"]=pet.DeepClone(),["consume"]=cost};
    }

    internal JsonObject GrowElf(string route,JsonObject request)
    {
        var bag=info["bag"]["petElf"].AsObject();
        string key=ReadString(request,"petElfEntityId","");
        string owner=ReadString(request,"petEntityId","");
        var pet=owner.Length==0?null:FindPet(owner);
        var elf=(owner.Length==0?bag[key]:pet?["equipments"]?["petElf"]) as JsonObject;
        if(elf==null || ReadString(elf,"entityId","")!=key)return Error(400,"未找到选中的真灵");
        int id=ReadInt(elf,"id",0), level=ReadInt(elf,"level",0);
        var cfg=FeatureRow("PetElf",id);
        if(cfg==null)return Error(400,"真灵配置缺失");
        int original=ReadInt(cfg,"originalId",0);
        string prefix=cfg["refineType"]+"_"+cfg["quality"]+"_";
        var rule=PetRule("PetElfRefine",prefix+level);
        var cost=new JsonArray();
        var give=new JsonArray();
        var reply=new JsonObject{["code"]=200,["consume"]=cost,["give"]=give};
        void Spend(int item,int n)
        {
            ConsumeBagItem(item,n);
            cost.Add(new JsonObject{["type"]="item",["subType"]=item,["count"]=n});
        }
        void ReturnItem(int item,int n)
        {
            if(item<=0 || n<=0)return;
            var entry=new JsonObject{["type"]="item",["subType"]=item,["count"]=n};
            AddGiveToBag(entry);
            give.Add(entry);
        }
        void Change(int target)
        {
            var row=FeatureRow("PetElf",target);
            foreach(string field in new[]{"id","quality","resourceId","name"})elf[field]=row[field].DeepClone();
            elf["level"]=0;
            elf["exp"]=0;
        }
        switch(route)
        {
            case "scene.petHandler.refinePetElf":
            {
                int item=ReadInt(request,"itemId",0);
                var stone=PetRule("PetElfRefineProp",item.ToString());
                if(stone==null || GetBagItemCount(item)<1)return Error(400,"强化石不足");
                int need=ReadInt(rule,"refineExp",0);
                if(need<=0 || PetRule("PetElfRefine",prefix+(level+1))==null)return Error(400,"强化已满");
                var odds=stone["probability"].ToString().Split(';').Select(int.Parse).ToArray();
                int roll=Random.Shared.Next(odds.Sum());
                int gain=int.Parse(stone["refineExp"].ToString().Split(';')[Array.FindIndex(odds,w=>(roll-=w)<0)]);
                int exp=ReadInt(elf,"exp",0)+gain;
                while(need>0 && exp>=need)
                {
                    exp-=need;
                    level++;
                    need=ReadInt(PetRule("PetElfRefine",prefix+level),"refineExp",0);
                }
                Spend(item,1);
                elf["exp"]=need>0?exp:0;
                elf["level"]=level;
                reply["exp"]=gain;
                break;
            }
            case "scene.petHandler.advancePetElf":
            {
                var row=PetRule("PetElfAdvance",id.ToString());
                if(row==null || level<ReadInt(row,"refineNum",0))return Error(400,"未满足进阶条件");
                int item=ReadInt(row,"subType",0),n=ReadInt(row,"count",0);
                var materials=(request["stuffs"] as JsonArray??new JsonArray()).Select(x=>x.ToString()).ToArray();
                if(GetBagItemCount(item)<n || materials.Distinct().Count()!=materials.Length ||
                   materials.Length!=ReadInt(row,"petElfNum",0) || materials.Any(k=>k==key ||
                   ReadInt(bag[k] as JsonObject,"id",0)!=original || ReadInt(bag[k] as JsonObject,"level",0)!=0))
                    return Error(400,"请检查进阶石和同种初始真灵");
                Change(ReadInt(row,"targetId",0));
                Spend(item,n);
                foreach(string k in materials)bag.Remove(k);
                reply["stuffs"]=request["stuffs"]?.DeepClone()??new JsonArray();
                break;
            }
            case "scene.petHandler.rebirthPetElf":
            {
                if(rule==null || (id==original && level==0))return Error(400,"当前真灵无需重生");
                var fee=rule["rebirthConsumePropNum"].ToString().Split(',').Select(int.Parse).ToArray();
                int copies=ReadInt(rule,"rebirth_petElfNum",0);
                if(GetBagItemCount(fee[0])<fee[1])return Error(400,"重生材料不足");
                if(bag.Count+copies>ReadInt(info["bag"].AsObject(),"petElfBagMax",20))return Error(400,"真灵背包空间不足");
                Spend(fee[0],fee[1]);
                var ids=rule["rebirth_subType"].ToString().Split(',');
                var counts=rule["rebirth_count"].ToString().Split(',');
                for(int i=0;i<ids.Length;i++)ReturnItem(int.Parse(ids[i]),int.Parse(counts[i]));
                Change(original);
                for(int i=0;i<copies;i++)
                {
                    var extra=elf.DeepClone().AsObject();
                    string token=Guid.NewGuid().ToString("N");
                    extra["entityId"]=token;
                    extra["fightStatus"]=-1;
                    bag[token]=extra;
                    give.Add(new JsonObject{["type"]="petElf",["subType"]=original,["count"]=1,["data"]=extra.DeepClone()});
                }
                break;
            }
            case "scene.petHandler.freePetElf":
            {
                if(pet!=null)return Error(400,"请先卸下真灵");
                var parts=cfg["resolveItem"].ToString().Split(',');
                if(parts.Length!=2)return Error(400,"该真灵无法放生");
                ReturnItem(int.Parse(parts[0]),int.Parse(parts[1]));
                bag.Remove(key);
                reply["petElfEntityId"]=key;
                Save();
                return reply;
            }
            default:return Error(400,"无效操作");
        }
        if(give.Count==0)reply.Remove("give");
        if(pet!=null)
        {
            elf=MarketplaceSpecialGrant.PreparedElf(this,elf,pet);
            pet["equipments"]["petElf"]=elf;
            SavePetState(pet);
            reply["pet"]=pet.DeepClone();
        }
        else Save();
        reply["petElf"]=elf.DeepClone();
        return reply;
    }
}
