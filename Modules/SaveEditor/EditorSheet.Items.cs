using System;
using System.Linq;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class EditorSheet
{
    private static int Id(JsonObject obj) => ReadInt(obj,"id",0);
    private static string Name(JsonObject obj,JsonObject row) =>
        ReadString(obj,"name",ReadString(row,"name",Id(obj).ToString()));

    private void Equipment(JsonObject item,string where,JsonObject holder=null)
    {
        int id=Id(item);
        if(!game.equipmentForgeCatalog.TryGetEquipment(id,out var row)) return;
        bool pet=ReadInt(row,"roleConditions",0)==11;
        bool soul=pet && ReadInt(row,"equType",0)==2;
        if(soul) row=game.ClientTable("Equipment")[id.ToString()] as JsonObject ?? row;
        var attached=item["sealedSoul"] as JsonObject;
        if(soul || game.equipmentForgeCatalog.TryGetReset(id,out _))
        {
            string category=soul?"魂魄":pet?"宠物装备":EquipmentContract.IsSpiritSlot(ReadString(row,"part",""))?"灵装":"人物装备";
            var g=Add(category,Name(item,row),where,item);
            foreach(string key in pet?CombatPowerService.PetKeys:CombatPowerService.RoleKeys)
            {
                if(!TryReadRange(row,key,out int lo,out int hi) || hi<=0) continue;
                // 装备展示裸值与附加值，魂魄的强化部分不参与洗练。
                int bonus=game.Power.SoulBonus(attached,key);
                g.Stat(key,lo,hi,bonus:bonus,write:n=>{
                    if(holder!=null) holder[key]=checked(ReadInt(holder,key,0)+n-ReadInt(item,key,0));
                    item[key]=n+bonus;
                });
            }
            g.finish=()=>{
                item.Remove("pendingResetAttr");
                item.Remove("attr");
                holder?.Remove("pendingResetAttr");
                holder?.Remove("attr");
            };
        }
        if(attached!=null) Equipment(attached,where+" · 已封魂",item);
    }

    private void Pet(JsonObject pet,string where)
    {
        var cfg=game.FeatureRow("Pet",Id(pet));
        if(cfg==null) return;
        string name=Name(pet,cfg);
        pets.Add(($"{pets.Count+1} · {name}（{where}）",pet));
        var g=Add("灵宠",name,where,pet);
        g.Basic("level","等级",ReadInt(pet,"level",1),1,game.MaxRoleLevel,n=>{
            pet["level"]=(int)n;
            pet["exp"]=0;
            pet["petEXP"]=0;
            finalize.Add(()=>{
                if(n>ReadInt(game.info["p1"].AsObject(),"level",1)) throw new ArgumentException("宠物等级不能超过人物等级");
            });
        });
        foreach(string key in new[]{"hpQualification","reHpQualification","atkQualification","defQualification","physical","bone","capacity"})
        {
            bool talent=!key.EndsWith("Qualification",StringComparison.Ordinal);
            string field=talent && cfg[key+"_reset"]!=null ? key+"_reset" : key;
            if(!TryReadRange(cfg,field,out int lo,out int hi) || hi<=0) continue;
            int bonus=talent?ReadInt(pet[key+"Progress"] as JsonObject,"level",0):0;
            g.Stat(key,lo,hi,1,bonus);
        }
        g.finish=()=>{
            if(pet["skill"]?["passivity"] is JsonObject skills && ReadInt(pet,"capacity",0)<skills.Count)
                throw new ArgumentException("潜力不足以容纳已学潜能，请先遗忘多余潜能");
        };
        foreach(var item in Items(pet["equipments"]))
            if(item["type"]?.ToString()=="equipment") Equipment(item,where+" · "+name);
    }

    private void Flag(JsonObject item,string where)
    {
        var row=game.FeatureRow("FormationFlag",Id(item));
        if(ReadInt(row,"isWash",0)==0) return;
        var g=Add(ReadInt(row,"isWash",0)==2?"阵眼":"精魄",Name(item,row),where,item);
        foreach(string key in SplitConfig(row,"attributes",';'))
            if(CombatPowerService.RoleKeys.Contains(key) && TryReadRange(row,key,out int lo,out int hi))
                g.Stat(key,lo,hi);
        g.finish=()=>{
            if(game.info["__formationWash"]?["entityId"]?.ToString()==item["entityId"]?.ToString())
                game.info.Remove("__formationWash");
        };
    }

    private void Wing(JsonObject wing,string where)
    {
        if((wing["inlayInfo"] ?? wing["featherInfo"]) is not JsonArray parts) return;
        foreach(var item in parts.OfType<JsonObject>())
            Feather(item,where+" · 翅膀 "+Id(wing)+" · 孔 "+(ReadInt(item,"pos",0)+1),wing);
    }

    private void Feather(JsonObject item,string where,JsonObject wing)
    {
        var row=game.FeatureRow("Feather",Id(item));
        if(row==null) return;
        var g=Add("羽毛",Name(item,row),where,item);
        // 仅编辑已经洗出的属性，不能额外增加词条数。
        foreach(string key in CombatPowerService.RoleKeys)
            if(ReadInt(item,key,0)>0 && TryReadRange(row,key,out int lo,out int hi)) g.Stat(key,lo,hi,1);
        g.finish=()=>{
            (game.info["pendingFeatherWashes"] as JsonObject)?.Remove(item["entityId"]?.ToString()??"");
            if(wing!=null)
            {
                wing["inlayInfo"]??=wing["featherInfo"].DeepClone();
                wing["featherInfo"]=wing["inlayInfo"].DeepClone();
            }
        };
    }

    private void Relic(JsonObject item,string where)
    {
        var row=game.FeatureRow("Magicweapon",Id(item));
        if(row==null) return;
        var g=Add("法宝",Name(item,row),where,item);
        if(TryReadRange(row,"growthRate",out int lo,out int hi)) g.Stat("growthRate",lo,hi,1);
        var wishes=ReadString(item,"fiveElements","").Split(',',StringSplitOptions.RemoveEmptyEntries);
        for(int i=0;i<wishes.Length && i<5;i++)
        {
            int index=i;
            if(int.TryParse(wishes[i],out int choice))
                g.Basic("wish"+i,"祝福 "+(i+1),choice,1,5,n=>wishes[index]=n.ToString());
        }
        g.finish=()=>{
            if(wishes.Distinct().Count()!=wishes.Length) throw new ArgumentException("同一件法宝不能选择重复祝福");
            item["fiveElements"]=string.Join(",",wishes);
            RelicLifecycle.Refresh(game,item);
        };
        foreach(var rune in Items(item["inlay"])) Rune(rune,where+" · "+g.name);
    }

    private void Rune(JsonObject item,string where)
    {
        var row=game.ClientTable("Rune")[Id(item).ToString()] as JsonObject;
        if(row==null) return;
        var keys=SplitConfig(row,"attributes",';');
        if(keys.Length<2 || !TryReadRange(row,keys[0],out int lo,out int hi)) return;
        var g=Add("灵符",Name(item,row),where,item);
        int Total()=>keys.Sum(k=>ReadInt(item,k,0));
        g.Stat("total",lo,hi,keys.Length,value:Total());
        foreach(string key in keys)
            g.Basic(key,Label(key),ReadInt(item,key,0),1,WashLimits.Ceiling("total"),n=>item[key]=(int)n);
        g.finish=()=>{
            var range=WashLimits.Get(item,"total",lo,hi);
            int total=Total();
            if(total<range.Min || total>range.Max || keys.Any(k=>ReadInt(item,k,0)<1))
                throw new ArgumentException($"{g.name} 词条总和应在 {range.Min} 到 {range.Max} 之间，每项至少 1");
        };
    }
}
