using System;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
    internal JsonObject SpiritAction(string route, JsonObject q)
    {
        int slot = ReadInt(q,"index",0);
        if(slot is < 0 or > 1 || info["p"+(slot+1)] is not JsonObject role)
            return Error(400,"角色无效");
        if(route.EndsWith(".setShowWeaponSpirit",StringComparison.Ordinal))
        {
            int show=ReadInt(q,"show",-1);
            if(show is not (0 or 1)) return Error(400,"显示参数无效");
            role["showWeaponSpirit"]=show;
            Save();
            return new JsonObject{["code"]=200,["index"]=slot,["show"]=show};
        }
        int id=ReadInt(q,"id",0);
        var row=FeatureRow("WeaponSpirit",id);
        int series=ReadInt(row,"series",0);
        if(series<=0) return Error(400,"器灵配置不存在");
        var bag=info["bag"].AsObject();
        var list=bag["weaponSpirit"] as JsonObject ?? new JsonObject();
        var equipped=role["equipments"]?["weaponSpirit"] as JsonObject;
        var owned=list.Select(p=>p.Value).OfType<JsonObject>().Append(equipped)
            .FirstOrDefault(x=>x!=null && (x==equipped || ReadInt(x,"index",0)==slot)
                && ReadInt(FeatureRow("WeaponSpirit",ReadInt(x,"id",0)),"series",0)==series);
        if(owned==null && ReadInt(row,"lv",0)!=1) return Error(400,"请先激活器灵");
        if(owned!=null)
        {
            if(ReadInt(owned,"id",0)!=id) return Error(400,"请刷新器灵等级");
            id=checked((int)ReadDouble(row,"nextId",0));
            row=FeatureRow("WeaponSpirit",id);
            if(ReadInt(row,"series",0)!=series) return Error(400,"器灵已满级");
        }
        int cost=ReadInt(row,"openCount",0), material=ReadInt(row,"openSubType",0);
        if(cost<=0 || material<=0 || GetBagItemCount(material)<cost) return Error(400,"器灵材料不足");
        ConsumeBagItem(material,cost);
        var entity=owned ?? new JsonObject{["entityId"]=Guid.NewGuid().ToString("N"),["index"]=slot,
            ["type"]="weaponSpirit",["part"]="weaponSpirit",["count"]=1};
        entity["id"]=id;
        entity["subType"]=id;
        entity["level"]=ReadInt(row,"lv",1);
        entity["quality"]=ReadInt(row,"quality",1);
        if(owned==null)
        {
            bag["weaponSpirit"] ??= list;
            list[entity["entityId"].ToString()]=entity;
        }
        if(slot==0) SaveActiveRoleLoadout(role);
        Save();
        return new JsonObject{["code"]=200,["weaponSpirit"]=entity.DeepClone(),
            ["give"]=owned==null?new JsonArray(entity.DeepClone()):new JsonArray(),
            ["consume"]=new JsonArray(new JsonObject{["type"]="item",["subType"]=material,["count"]=cost})};
    }

    private JsonObject SweepStage(JsonObject q)
    {
        int mid=ReadInt(q,"mid",0);
        var row=FeatureRow("Sweep",mid);
        var stage=FeatureRow("Dungeon",mid);
        if(row==null || stage==null || ReadInt(row,"type",-1)!=0 || ReadInt(stage,"onlineCopy",0)!=0)
            return Error(400,"该关卡不支持普通扫荡");
        int gate=ReadInt(row,"openSweepDungeonId",-1);
        var record=(info["dungeon"] as JsonArray)?.OfType<JsonObject>().FirstOrDefault(x=>ReadInt(x,"id",0)==mid);
        if(record==null || !IsDungeonPassed(mid) || gate>0 && !IsDungeonPassed(gate)
            || ReadInt(record,"star",0)<ReadInt(row,"star",0)) return Error(400,"请先满足通关和星级条件");
        var cost=FeatureRow("ConsumeConfig",ReadInt(row,"consumeId",0));
        int price=ReadInt(cost,"consume_count",0);
        if(price<=0 || ReadString(cost,"consume_subType","")!="sweepEnergy") return Error(400,"扫荡消耗配置无效");
        RefreshSweepEnergy();
        int balance=ReadInt(info,"sweepEnergy",0);
        if(balance<price) return Error(400,"扫荡能量不足");
        string today=DateTime.Today.ToString("yyyyMMdd");
        int used=ReadString(record,"sweepDay",today)==today?ReadInt(record,"dailyCount",0):0;
        int limit=ReadInt(stage,"dailyCountMax",-1);
        if(limit>0 && used>=limit) return Error(400,"今日扫荡次数已用完");
        var drops=new JsonArray();
        foreach(string key in ReadString(row,"dropId","").Split(';'))
        {
            if(int.TryParse(key,out int dropId) && dropId>0 && dropCatalog.TryGet(dropId,out var def))
                AddDropValues(drops,0,0,def,(uint)Random.Shared.Next());
        }
        if(drops.Count==0) return Error(400,"未生成奖励，未扣除能量");
        var give=new JsonArray();
        foreach(JsonObject drop in drops) give.Add(ApplyDropGive(drop));
        info["sweepEnergy"]=balance-price;
        record["dailyCount"]=used+1;
        record["sweepDay"]=today;
        Save();
        return new JsonObject{["code"]=200,["give"]=give,["dungeon"]=record.DeepClone(),
            ["consume"]=new JsonArray(new JsonObject{["type"]="coin",["subType"]="sweepEnergy",["count"]=price})};
    }

    private void RefreshSweepEnergy()
    {
        string today=DateTime.Today.ToString("yyyyMMdd");
        if(ReadString(info,"sweepEnergyDay","")==today) return;
        int max=ReadInt(FeatureRow("VIP",ReadInt(info["vip"] as JsonObject,"level",0)),"sweepEnergyMax",30);
        info["sweepEnergy"]=Math.Max(max,ReadInt(info,"sweepEnergy",0));
        info["sweepEnergyDay"]=today;
    }
}
