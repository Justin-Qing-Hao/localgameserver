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
    internal void RepairBagElves(JsonObject entered)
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
                pet["equipments"]["petElf"]=PreparedElf(elf,pet);
                game.RecalculatePetFightPower(pet);
            }
            changed=true;
        }
        if(game.info["bag"]?["petElf"] is JsonObject elves)
            foreach(var pair in elves) Repair(pair.Value as JsonObject);
        if(game.info["bag"]?["pet"] is JsonObject pets)
            foreach(var pair in pets) Repair(pair.Value?["equipments"]?["petElf"] as JsonObject,pair.Value as JsonObject);
        foreach(string slot in new[]{"p1","p2"})
            if(game.info[slot]?["equipments"]?["pet"] is JsonObject pet)
            {
                Repair(pet["equipments"]?["petElf"] as JsonObject,pet);
                if(changed && entered[slot]?["equipments"] is JsonObject gear) gear["pet"]=pet.DeepClone();
            }
        if(!changed) return;
        if(entered["bag"] is JsonObject bag)
            foreach(string k in new[]{"petElf","pet"}) bag[k]=game.info["bag"][k]?.DeepClone();
        game.Save();
    }

    private JsonObject SoulConfig(JsonObject item) => item==null ? null : PetRule("Equipment",ReadInt(item,"id",0).ToString());
    private bool IsPetSoul(JsonObject item) => ReadInt(SoulConfig(item),"equType",0)==2 && ReadInt(SoulConfig(item),"roleConditions",0)==11;

    internal JsonObject FindPetGear(string entityId)
    {
        if(string.IsNullOrWhiteSpace(entityId)) return null;
        JsonObject Locate(JsonObject pet) => pet?["equipments"] is JsonObject slots
            ? FindEquippedItem(slots,entityId) : null;
        foreach(string role in new[]{"p1","p2"})
            if(Locate(game.info[role]?["equipments"]?["pet"] as JsonObject) is JsonObject active) return active;
        if(game.info["bag"]?["pet"] is JsonObject pets)
            foreach(var entry in pets)
                if(Locate(entry.Value as JsonObject) is JsonObject stored) return stored;
        return null;
    }

    // Sealing stores the soul contribution in the displayed equipment attributes.
    internal int SoulBonus(JsonObject soul,string field)
    {
        if(soul==null || !PetPowerAttributes.Contains(field)) return 0;
        return ReadInt(soul,field,0)+ReadInt(soul,"level",0)*ReadInt(SoulConfig(soul),field+"Add",0);
    }

    internal JsonObject PetSoul(JsonObject q)
    {
        string action=ReadString(q,"action",""), target=ReadString(q,"target",""), key=ReadString(q,"soul","");
        var bag=game.info["bag"]["equip"].AsObject();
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
        // Resolve by entity ID on every request, including gear worn by resting pets.
        var pets = new System.Collections.Generic.List<JsonObject>();
        foreach(string role in new[]{"p1","p2"})
            if(game.info[role]?["equipments"]?["pet"] is JsonObject active) pets.Add(active);
        if(game.info["bag"]?["pet"] is JsonObject resting)
            pets.AddRange(resting.Select(x=>x.Value).OfType<JsonObject>());
        string[] parts={"armet","glove","armour","caliga"};
        var worn = pets.SelectMany(p=>parts.Select(part=>p["equipments"]?[part] as JsonObject))
            .Where(g=>IsPetSoul(g?["sealedSoul"] as JsonObject)).ToArray();
        JsonObject Holder(string id)=>worn.FirstOrDefault(g=>g["sealedSoul"]["entityId"]?.ToString()==id);
        var holder=gear==null ? Holder(key) : null;
        if(holder!=null) soul=holder["sealedSoul"].AsObject();
        string SPart(JsonObject item)=>ReadString(SoulConfig(item),"part","");
        int Level(JsonObject item)=>ReadInt(item,"level",0);
        JsonObject Refine(JsonObject item,int level)=>PetRule("EquRefine",(ReadInt(SoulConfig(item),"series",0)*1000+level).ToString());
        JsonObject Upgrade(JsonObject item)=>Level(item)<ReadInt(SoulConfig(item),"refineMax",0)?Refine(item,Level(item)+1):null;
        JsonObject Inherit(JsonObject item)=>PetRule("EquInherit",item["id"].ToString());
        bool Allowed(JsonObject item)=>IsPetSoul(item) && (gear==null || SPart(item)==SPart(gear));
        void ApplyDelta(JsonObject equipment,JsonObject before,JsonObject after)
        {
            if(equipment==null) return;
            foreach(string field in PetPowerAttributes)
                equipment[field]=ReadInt(equipment,field,0)-SoulBonus(before,field)+SoulBonus(after,field);
            equipment.Remove("pendingResetAttr");
            equipment.Remove("attr");
        }
        void SaveGear(JsonObject equipment)
        {
            game.SaveEquipmentMutation(equipment);
            if(equipment==null) return;
            reply["equip"]=equipment.DeepClone();
            if(equipment.Parent?.Parent is JsonObject owner && owner["equipments"]==equipment.Parent)
                reply["pet"]=owner.DeepClone();
        }
        var advanced=EquipmentModule.ParseCommonCost(game.equipmentForgeCatalog.GetCommon("equPetReset","item,101026009,1"));
        var single=EquipmentModule.ParseCommonCost(game.equipmentForgeCatalog.GetCommon("equPetResetSingleAttr","item,101026009,2"));
        if(action!="list")
        {
            if(action!="remove" && !Allowed(soul)) return Error(400,"魂魄或部位不匹配");
            if((action is "seal" or "remove")!=(gear!=null)) return Error(400,"操作目标不匹配");
            if(gear!=null)
            {
                if(action=="remove" && (attached==null || bag.Count>=ReadInt(game.info["bag"].AsObject(),"equipBagMax",40)))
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
                ApplyDelta(gear,attached,gear["sealedSoul"] as JsonObject);
                SaveGear(gear);
            }
            else
            {
                var before=soul.DeepClone().AsObject();
                var consume=new JsonArray();
                if(action=="inherit")
                {
                    string from=ReadString(q,"source","");
                    var source=bag[from] as JsonObject;
                    int cost=ReadInt(Inherit(soul),"refineInheritSpirit",-1);
                    if(!IsPetSoul(source) || Level(source)<=Level(soul) || SPart(source)!=SPart(soul)
                        || !ReadString(Inherit(soul),"refineInheritEquId","").Split(';').Contains(source["id"].ToString())
                        || cost<0 || game.Wallet.Get("spirit")<cost) return Error(400,"继魂条件不满足或灵魂不足");
                    game.Wallet.Set("spirit",game.Wallet.Get("spirit")-cost);
                    soul["level"]=Level(source);
                    bag.Remove(from);
                    reply["removed"]=from;
                    consume.Add(new JsonObject{["type"]="coin",["subType"]="spirit",["count"]=cost});
                }
                else if(action is "up" or "all")
                {
                    while(Upgrade(soul) is JsonObject up && game.Equipment.CanConsumeRefine(up,out _))
                    {
                        foreach(var entry in game.Equipment.ConsumeRefine(up)) consume.Add(entry.DeepClone());
                        soul["level"]=Level(soul)+1;
                        if(action=="up") break;
                    }
                    if(Level(soul)==Level(before)) return Error(400,"强化已满或材料、灵魂不足");
                }
                else if(action is "wash" or "advanced" or "single")
                {
                    var cost=action=="single"?single:action=="advanced"?advanced:PetRule("EquReset",soul["id"].ToString());
                    if(cost==null || !game.CanConsumeConfigured(cost,DetectConsumeSeparator(cost),out _)) return Error(400,"洗魂材料不足");
                    var preview=new JsonObject();
                    foreach(string k in PetPowerAttributes)
                        if((action!="single" || ReadString(q,"source","")==k) && TryReadRange(SoulConfig(soul),k,out int lo,out int hi) && hi>0)
                            preview[k]=Random.Shared.Next(lo,hi+1);
                    if(preview.Count==0) return Error(400,"无效洗魂属性");
                    consume=game.ConsumeConfigured(cost,DetectConsumeSeparator(cost));
                    soul["pendingResetAttr"]=preview;
                }
                else if((action is "accept" or "keep") && soul["pendingResetAttr"] is JsonObject preview)
                {
                    if(action=="accept")
                        foreach(var field in preview.Where(e=>PetPowerAttributes.Contains(e.Key))) soul[field.Key]=field.Value.DeepClone();
                    soul.Remove("pendingResetAttr");
                    soul.Remove("attr");
                }
                else return Error(400,"无效魂魄操作");
                if(action is "accept" or "up" or "all" or "inherit") ApplyDelta(holder,before,soul);
                reply["consume"]=consume;
                SaveGear(holder);
            }
        }

        JsonObject Row(JsonObject item,bool equipped)
        {
            var cfg=SoulConfig(item);
            var up=Upgrade(item);
            var wash=PetRule("EquReset",item["id"].ToString());
            var attrs=new JsonArray();
            string[] names={"生命","攻击","防御","暴击","命中","闪避","守护","幸运","韧性","回血"};
            string[] fields={"hpMax","atk","phyDef","critical","hit","dodge","guardian","lucky","toughness","reHP"};
            for(int i=0;i<fields.Length;i++)
            {
                string k=fields[i];
                if(!TryReadRange(cfg,k,out int min,out int max) || max<=0) continue;
                attrs.Add(new JsonObject{["key"]=k,["name"]=names[i],["value"]=ReadInt(item,k,0),["add"]=ReadInt(cfg,k+"Add",0),
                    ["min"]=min,["max"]=max,["preview"]=item["pendingResetAttr"]?[k]?.DeepClone()});
            }
            var ids=ReadString(up,"consume_subType","").Split(';').Last();
            return new JsonObject{
                ["key"]=item["entityId"].ToString(),["item"]=item.DeepClone(),["worn"]=equipped,
                ["name"]=cfg["name"].DeepClone(),["part"]=SPart(item),["level"]=Level(item),["attrs"]=attrs,
                ["power"]=ClampPowerToInt(PetPowerAttributes.Sum(k=>SoulBonus(item,k)*game.AttributePowerWeight(k))),
                ["current"]=Refine(item,Level(item))?["refineName"]?.ToString()??"残魂0",
                ["next"]=up?["refineName"]?.ToString(),["stone"]=ParsePositiveInt(ids.Split('+')[0]),
                ["have"]=ParseIdList(ids,'+').Sum(game.Inventory.Count),["need"]=ParsePositiveInt(ReadString(up,"consume_count","0").Split(';').Last()),
                ["money"]=up==null?0:EquipmentModule.ConfiguredCoinCost(up,"spirit",';'),["inherit"]=ReadInt(Inherit(item),"refineInheritSpirit",-1),
                ["washId"]=ReadInt(wash,"consume_subType",0),["washNeed"]=ReadInt(wash,"consume_count",0),
                ["washHave"]=game.Inventory.Count(ReadInt(wash,"consume_subType",0)),["pending"]=item["pendingResetAttr"]!=null
            };
        }
        var rows=new JsonArray();
        foreach(var item in bag.Select(p=>p.Value as JsonObject).Where(Allowed)) rows.Add(Row(item,false));
        if(gear!=null)
        {
            if(gear["sealedSoul"] is JsonObject current) reply["attached"]=Row(current,true);
            reply["hint"]=SPart(gear) switch{"armet"=>"护盔可封印【锐魂】","glove"=>"爪套可封印【锋魂】","armour"=>"护甲可封印【体魂】",_=>"蹄甲可封印【疾魂】"};
        }
        else
        {
            var owners=new JsonArray();
            foreach(var pet in pets)
            {
                var slots=new JsonArray();
                foreach(string part in parts)
                {
                    var current=pet["equipments"]?[part]?["sealedSoul"] as JsonObject;
                    if(IsPetSoul(current)) rows.Add(Row(current,true));
                    slots.Add(current?["entityId"]?.ToString()??"");
                }
                string nick=ReadString(pet,"nickName","");
                owners.Add(new JsonObject{["name"]=nick.Length>0?nick:ReadString(pet,"name","灵宠"),["id"]=pet["id"]?.DeepClone(),["sex"]=ReadInt(pet,"sex",1),["slots"]=slots});
            }
            reply["pets"]=owners;
            reply["advanced"]=ReadInt(advanced,"consume_count",1);
            reply["single"]=ReadInt(single,"consume_count",2);
        }
        reply["rows"]=rows;
        return reply;
    }
}
