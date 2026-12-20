using System;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
    private void RepairBagElves(JsonObject entered)
    {
        bool changed=false;
        void Repair(JsonObject elf,JsonObject pet=null)
        {
            if(elf==null || PetRule("PetElf",elf["id"]?.ToString()??"") is not JsonObject cfg) return;
            string prefix=cfg["refineType"]+"_"+cfg["quality"]+"_";
            if(PetRule("PetElfRefine",prefix+elf["level"])!=null && elf["exp"]!=null) return;
            if(PetRule("PetElfRefine",prefix+elf["level"])==null) elf["level"]=0;
            elf["exp"]??=0;
            foreach(string k in new[]{"quality","name","resourceId","part","type"}) elf[k]=cfg[k]?.DeepClone();
            if(pet!=null)
            {
                pet["equipments"]["petElf"]=MarketplaceSpecialGrant.PreparedElf(this,elf,pet);
                RecalculatePetFightPower(pet);
            }
            changed=true;
        }
        if(info["bag"]?["petElf"] is JsonObject elves)
            foreach(var pair in elves) Repair(pair.Value as JsonObject);
        if(info["bag"]?["pet"] is JsonObject pets)
            foreach(var pair in pets) Repair(pair.Value?["equipments"]?["petElf"] as JsonObject,pair.Value as JsonObject);
        foreach(string slot in new[]{"p1","p2"})
            if(info[slot]?["equipments"]?["pet"] is JsonObject pet)
            {
                Repair(pet["equipments"]?["petElf"] as JsonObject,pet);
                if(changed && entered[slot]?["equipments"] is JsonObject gear) gear["pet"]=pet.DeepClone();
            }
        if(!changed) return;
        if(entered["bag"] is JsonObject bag)
            foreach(string k in new[]{"petElf","pet"}) bag[k]=info["bag"][k]?.DeepClone();
        Save();
    }

    private JsonObject SoulConfig(JsonObject item) => item==null ? null : PetRule("Equipment",ReadInt(item,"id",0).ToString());
    private bool IsPetSoul(JsonObject item) => ReadInt(SoulConfig(item),"equType",0)==2 && ReadInt(SoulConfig(item),"roleConditions",0)==11;

    private JsonObject FindPetGear(string entityId)
    {
        if(string.IsNullOrWhiteSpace(entityId)) return null;
        JsonObject Locate(JsonObject pet) => pet?["equipments"] is JsonObject slots
            ? FindEquippedItem(slots,entityId) : null;
        foreach(string role in new[]{"p1","p2"})
            if(Locate(info[role]?["equipments"]?["pet"] as JsonObject) is JsonObject active) return active;
        if(info["bag"]?["pet"] is JsonObject pets)
            foreach(var entry in pets)
                if(Locate(entry.Value as JsonObject) is JsonObject stored) return stored;
        return null;
    }

    // Sealing stores the soul contribution in the displayed equipment attributes.
    private int SoulBonus(JsonObject soul,string field)
    {
        if(soul==null || !PetPowerAttributes.Contains(field)) return 0;
        return ReadInt(soul,field,0)+ReadInt(soul,"level",0)*ReadInt(SoulConfig(soul),field+"Add",0);
    }

    private JsonObject PetSoul(JsonObject q)
    {
        string action=ReadString(q,"action",""), target=ReadString(q,"target",""), key=ReadString(q,"soul","");
        var bag=info["bag"]["equip"].AsObject();
        JsonObject gear=null;
        if(target!="")
        {
            gear=FindPetGear(target) ?? bag[target] as JsonObject;
            if(gear==null || ReadInt(SoulConfig(gear),"roleConditions",0)!=11 || IsPetSoul(gear))
                return Error(400,"请选择灵宠装备");
        }
        var reply=new JsonObject{["code"]=200};
        var soul=bag[key] as JsonObject;
        var attached=gear?["sealedSoul"] as JsonObject;
        bool Allowed(JsonObject item)=>IsPetSoul(item) && (gear==null || SPart(item)==SPart(gear));
        string SPart(JsonObject item)=>ReadString(SoulConfig(item),"part","");
        int Level(JsonObject item)=>ReadInt(item,"level",0);
        string Title(JsonObject item)=>ReadString(SoulConfig(item),"name","")+" +"+Level(item);
        JsonObject Upgrade(JsonObject item)=>PetRule("EquRefine",(ReadInt(SoulConfig(item),"series",0)*1000+Level(item)+1).ToString());
        JsonObject Inherit(JsonObject item)=>PetRule("EquInherit",item["id"].ToString());
        bool ValidSource(JsonObject item,JsonObject source)=>source!=null && IsPetSoul(source) && Level(source)>Level(item)
            && ReadString(Inherit(item),"refineInheritEquId","").Split(';').Contains(source["id"].ToString());
        string Detail(JsonObject item,JsonObject attrs)
        {
            string[] names={"生命","回血","攻击","防御","命中","闪避","暴击","韧性","幸运","守护"};
            string[] fields={"hpMax","reHP","atk","phyDef","hit","dodge","critical","toughness","lucky","guardian"};
            return Title(item)+"\n"+string.Join("   ",fields.Select((k,i)=>(name:names[i],v:ReadInt(attrs,k,0)+Level(item)*ReadInt(SoulConfig(item),k+"Add",0)))
                .Where(x=>x.v>0).Select(x=>x.name+" +"+x.v));
        }
        if(action!="list")
        {
            if(action!="remove" && !Allowed(soul)) return Error(400,"魂魄或部位不匹配");
            if((action is "seal" or "remove")!=(gear!=null)) return Error(400,"操作目标不匹配");
            if(action is "seal" or "remove")
            {
                if(action=="remove" && (attached==null || bag.Count>=ReadInt(info["bag"].AsObject(),"equipBagMax",40)))
                    return Error(400,"没有已封魂魄或装备背包已满");
                if(attached!=null)
                {
                    string old=attached["entityId"].ToString();
                    if(bag.ContainsKey(old)) return Error(400,"魂魄记录冲突");
                    gear.Remove("sealedSoul");
                    bag[old]=attached;
                    reply["returned"]=attached.DeepClone();
                }
                if(action=="seal")
                {
                    bag.Remove(key);
                    soul.Remove("pendingResetAttr");
                    soul.Remove("attr");
                    gear["sealedSoul"]=soul;
                    reply["removed"]=key;
                }
                foreach(var k in PetPowerAttributes)
                {
                    gear[k]=ReadInt(gear,k,0)-SoulBonus(attached,k)+SoulBonus(gear["sealedSoul"] as JsonObject,k);
                }
                gear.Remove("pendingResetAttr");
                reply["equip"]=gear.DeepClone();
                SaveEquipmentMutation(gear);
            }
            else if(action=="inherit")
            {
                string from=ReadString(q,"source","");
                var source=bag[from] as JsonObject;
                int cost=ReadInt(Inherit(soul),"refineInheritSpirit",-1);
                if(!ValidSource(soul,source) || cost<0 || GetMoney("spirit")<cost) return Error(400,"继魂条件不满足或灵魂不足");
                SetMoney("spirit",GetMoney("spirit")-cost);
                soul["level"]=Level(source);
                bag.Remove(from);
                reply["removed"]=from;
                reply["consume"]=new JsonArray(new JsonObject{["type"]="coin",["subType"]="spirit",["count"]=cost});
                Save();
            }
            else
            {
                var payload=new JsonObject{["entityId"]=key,["sure"]=action=="accept"?1:0};
                var result=action switch{
                    "up"=>RefineEquipment(payload),
                    "wash"=>ResetEquipment(payload,false),
                    "keep" or "accept"=>ConfirmResetEquipment(payload),
                    _=>Error(400,"未知魂魄操作")};
                if(ReadInt(result,"code",0)!=200) return result;
                reply["consume"]=result["consume"]?.DeepClone();
            }
            reply["message"]="操作成功";
        }
        if(gear!=null)
        {
            reply["name"]=SoulConfig(gear)["name"].DeepClone();
            if(gear["sealedSoul"] is JsonObject current) reply["attached"]="已封魂 · "+Detail(current,current);
        }
        var rows=new JsonArray();
        var options=bag.Select(p=>p.Value as JsonObject).Where(Allowed).ToArray();
        foreach(var item in options)
        {
            var up=Upgrade(item);
            var wash=PetRule("EquReset",item["id"].ToString());
            var row=new JsonObject{["key"]=item["entityId"].DeepClone(),["item"]=item.DeepClone(),
                ["title"]=Title(item),["detail"]=Detail(item,item),["canUp"]=up!=null,
                ["cost"]=(up==null?"强化已满":"炼魂需灵魂 "+up["consume_count"].ToString().Replace(";","，灵纹妖玉或万能强化石 "))+"\n洗魂需灵纹玉髓 "+wash?["consume_count"]};
            if(item["pendingResetAttr"] is JsonObject preview) row["pending"]="洗魂预览 · "+Detail(item,preview);
            var source=options.FirstOrDefault(x=>ValidSource(item,x));
            if(source!=null)
            {
                row["source"]=source["entityId"].DeepClone();
                row["sourceTitle"]=Title(source);
                row["cost"]=row["cost"]+"\n继魂需灵魂 "+Inherit(item)["refineInheritSpirit"];
            }
            rows.Add(row);
        }
        reply["rows"]=rows;
        return reply;
    }
}
