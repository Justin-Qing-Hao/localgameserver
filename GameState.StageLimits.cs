using System;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
    private const string NightmarePool = "1400200";
    private static string StageDay => DateTimeOffset.UtcNow.ToOffset(TimeSpan.FromHours(8)).ToString("yyyyMMdd");
    private static bool Elite(int id) => id is >= 30010 and <= 30800 && id % 10 == 0;
    private static bool Nightmare(int id) => id is >= 40010 and <= 40270 && id % 10 == 0;

    internal int StageParent(int mid)
    {
        if (mid is not (>= 1002 and < 2000 or >= 30011 and < 40000)) return mid;
        var row = FeatureRow("Dungeon",mid);
        if (row == null) return mid;
        if (mid < 2000)
        {
            // A hidden route can pass through several rooms before rejoining the main path.
            // Only the terminal room points to the same next stage as the main entrance.
            int next = ReadInt(row,"nextId",-1);
            var visited = new System.Collections.Generic.HashSet<int> { mid };
            int source = ReadInt(row,"fromId",-1);
            while (source is >= 1002 and < 2000 && visited.Add(source))
                source = ReadInt(FeatureRow("Dungeon",source),"fromId",-1);
            if (source is < 1 or > 80 || (next <= 0 && source != 80)) return mid;
            return ReadInt(FeatureRow("Dungeon",source),"nextId",-2) == next ? source : mid;
        }
        int parent = ReadInt(row,"comefromId",-1);
        if (parent is not (>=1 and <=80) && !Elite(parent)) return mid;
        var main = FeatureRow("Dungeon",parent);
        if (main == null || ReadInt(row,"nextId",-1) != ReadInt(main,"nextId",-2)) return mid;
        string name = ReadString(row,"name","");
        return name.EndsWith("-BOSS") || name.EndsWith("-宫殿") ? parent : mid;
    }

    private JsonObject StageRecord(int mid) =>
        (info["dungeon"] as JsonArray)?.OfType<JsonObject>().FirstOrDefault(x=>ReadInt(x,"id",0)==mid);

    private void RestoreStageProgress()
    {
        if (info["dungeon"] is not JsonArray list) return;
        foreach (var child in list.OfType<JsonObject>().ToArray())
        {
            int mid=ReadInt(child,"id",0), wins=ReadInt(child,"passNum",0);
            if (wins<=0) continue;
            int parent=StageParent(mid);
            if (parent==mid || StageRecord(parent) is JsonObject prior && ReadInt(prior,"passNum",0)>0) continue;
            int bits=ReadInt(child,"starInfo",0);
            ProgressConsistency.RecordWin(this,parent,Math.Max(1,ReadInt(child,"star",0)),bits|1);
            var record=StageRecord(parent);
            record["passNum"]=wins;
            record["allCount"]=Math.Max(wins,ReadInt(child,"allCount",0));
        }
    }

    private void RefreshStageDay()
    {
        string day=StageDay;
        if (ReadString(info,"stageCountDay","")!=day)
        {
            if (info["dungeon"] is JsonArray list)
                foreach (var record in list.OfType<JsonObject>())
                {
                    int id=ReadInt(record,"id",0);
                    if (Elite(id)||Nightmare(id)) record["dailyCount"]=0;
                }
            info["stageCountDay"]=day;
            info["nightmareUsed"]=0;
        }
        if (ReadString(info,"sweepEnergyDay","")!=day)
        {
            int level=ReadInt(info["vip"] as JsonObject,"level",0);
            int max=ReadInt(FeatureRow("VIP",level),"sweepEnergyMax",30);
            info["sweepEnergy"]=Math.Max(max,ReadInt(info,"sweepEnergy",0));
            info["sweepEnergyDay"]=day;
        }
    }

    private int StageUsed(int mid) => Nightmare(mid) ? ReadInt(info,"nightmareUsed",0)
        : ReadInt(StageRecord(mid),"dailyCount",0);

    internal void SpendStageRun(int mid)
    {
        if (!Elite(mid) && !Nightmare(mid)) return;
        RefreshStageDay();
        int used=StageUsed(mid);
        if (used>=2) throw new InvalidOperationException("今日次数已用完");
        if (Nightmare(mid)) info["nightmareUsed"]=used+1;
        var record=StageRecord(mid);
        record["dailyCount"]=ReadInt(record,"dailyCount",0)+1;
    }

    private static bool WildStage(int mid) => mid is >=1410101 and <=1410113;

    private JsonObject SetFashionVisibility(JsonObject q)
    {
        int index=ReadInt(q,"index",0), show=ReadInt(q,"show",-1);
        if(index is not (0 or 1) || show is not (0 or 1) || info[index==0?"p1":"p2"] is not JsonObject role)
            return Error(400,"角色或时装显示选项无效");
        role["showFashion"]=show;
        if(index==0) SaveActiveRoleLoadout(role);
        Save();
        return new JsonObject{["code"]=200,["index"]=index,["show"]=show};
    }

    private int WildCount()
    {
        var rule=FeatureRow("DungeonTreasureShare",1400100);
        int max=ReadInt(rule,"challengeNumMax",10);
        int count=ReadInt(info,"wildRemaining",ReadInt(rule,"initChallengeNum",2));
        string today=StageDay;
        if(DateTime.TryParseExact(ReadString(info,"wildDay",""),"yyyyMMdd",null,System.Globalization.DateTimeStyles.None,out var last))
        {
            int days=(DateTime.ParseExact(today,"yyyyMMdd",null)-last).Days;
            if(days>0 && count<max) count=Math.Min(max,count+Math.Min(max,days)*ReadInt(rule,"challengeNumDaily",2));
        }
        info["wildDay"]=today;
        info["wildRemaining"]=Math.Max(0,count);
        return ReadInt(info,"wildRemaining",0);
    }

    private void StageCounters(JsonObject reply,int reserved=0)
    {
        reply["everyDaySetting"] ??= new JsonObject();
        reply["dungeonTreasure"] ??= new JsonObject();
        reply["dungeonTreasure"]["1400100"]=new JsonObject { ["remainCnt"]=WildCount() };
        reply["dungeonTreasure"][NightmarePool]=new JsonObject {
            ["remainCnt"]=Math.Max(0,2-ReadInt(info,"nightmareUsed",0)-reserved)
        };
    }

    private JsonObject BuyStageRuns(JsonObject request, bool shared)
    {
        int id = ReadInt(request,"id",ReadInt(request,"dungeonId",0));
        int count = request["buyNum"] != null ? ReadInt(request,"buyNum",0)
            : request["num"] == null ? 1 : ReadInt(request,"num",0);
        if(count is <1 or >1000) return Error(400,"单次可购买1至1000次");
        if(!shared && id is >=300101 and <=300113)
            return DailyHandlerContract.BuyForestRuns(this,id,count);
        int mid = shared ? 40010 : StageParent(id);
        if(shared && id==1400100 && info["p1"]!=null)
        {
            var rule=FeatureRow("DungeonTreasureShare",id);
            int left=WildCount();
            if(left>int.MaxValue-count) return Error(400,"超出蛮荒奖励次数上限");
            int cost=checked(count*ReadInt(rule,"purchaseTicket",0));
            if(cost<=0 || GetMoney("ticket")<cost) return Error(400,"点券不足");
            SetMoney("ticket",GetMoney("ticket")-cost);
            info["wildRemaining"]=left+count;
            var result=new JsonObject{["code"]=200,["ticket"]=GetMoney("ticket"),
                ["consume"]=new JsonArray(new JsonObject{["type"]="coin",["subType"]="ticket",["count"]=cost})};
            StageCounters(result);
            Save();
            return result;
        }
        if (info["p1"] == null || (shared ? id != 1400200 : !Elite(mid)))
            return Error(400,"关卡或购买数量无效");
        RefreshStageDay();
        var record = StageRecord(mid);
        if (!shared && (record == null || StageUsed(mid)<2))
            return Error(400,"该关卡仍有可用次数");
        int unit = shared ? ReadInt(FeatureRow("DungeonTreasureShare",id),"purchaseTicket",0)
                          : ReadInt(FeatureRow("Dungeon",mid),"consume_count",0);
        int price = checked(unit * count);
        int balance = GetMoney("ticket");
        if (price <= 0 || balance < price) return Error(400,"点券不足或购买价格无效");
        // The client displays max minus dailyCount. Negative usage represents prepaid runs.
        if (shared) info["nightmareUsed"] = checked(StageUsed(mid)-count);
        else record["dailyCount"] = StageUsed(mid)-count;
        SetMoney("ticket",balance-price);
        Save();
        var reply = new JsonObject { ["code"]=200, ["ticket"]=balance-price,
            ["consume"]=new JsonArray(new JsonObject { ["type"]="coin",["subType"]="ticket",["count"]=price }) };
        if (shared) StageCounters(reply);
        else reply["dungeon"] = record.DeepClone();
        return reply;
    }

    private JsonObject StageRequest(string route, JsonObject payload)
    {
        int mid=StageParent(ReadInt(payload,"mid",0));
        if (route=="scene.copyHandler.sweep" && TowerFloor(mid))
        {
            RefreshStageDay();
            return SweepStage(mid,ReadInt(payload,"type",0)==1);
        }
        if (Elite(mid)||Nightmare(mid))
        {
            RefreshStageDay();
            if (route=="scene.copyHandler.sweep") return SweepStage(mid,ReadInt(payload,"type",0)==1);
            if (StageUsed(mid)>=2)
            {
                string msg=Nightmare(mid)?"今日噩梦共享次数已用完":"该精英关卡今日次数已用完";
                return route=="scene.copyHandler.canEnterCopy"
                    ? new JsonObject { ["code"]=200, ["canEnter"]=false, ["msg"]=msg }
                    : Error(400,msg);
            }

        }
        return HandleCore(route,payload);
    }

    private static bool TowerFloor(int id) => id is >=100201 and <=100204 or >=100301 and <=100303
        or >=300101 and <=300113 or 700101 or 700201 or 700301 || id is >=400101 and <=401501 && id%100==1 || id is >=100101 and <=100109 || id is >=100011 and <=100091 && id%10==1;

    private JsonObject SweepStage(int mid, bool confirmed)
    {
        if (activeCopy!=null) return Error(400,"请先结束当前战斗");
        var row=FeatureRow("Sweep",mid);
        var record=StageRecord(mid);
        bool tower=TowerFloor(mid);
        int sweepType = mid is >=300101 and <=300112 ? 1 : mid==300113 ? 4 : tower ? 2 : Elite(mid) ? 0 : 4;
        if (row==null || ReadInt(row,"type",-1)!=sweepType) return Error(400,"该关卡未开放速通");
        int gate=ReadInt(row,"openSweepDungeonId",-1);
        if ((!tower && (record==null || !IsDungeonPassed(mid))) || gate>0 && !IsDungeonPassed(gate)
            || ReadInt(record,"star",0)<ReadInt(row,"star",3)) return Error(400,"请先满足通关和星级条件");
        var cost=FeatureRow("ConsumeConfig",ReadInt(row,"consumeId",0));
        int price=ReadInt(cost,"consume_count",0);
        if(price<=0 || ReadString(cost,"consume_subType","")!="sweepEnergy") return Error(400,"速通消耗配置无效");
        int balance=ReadInt(info,"sweepEnergy",0);
        // Only the confirmed repeat action may spend tickets. Buy only the missing resources.
        bool extraRun = StageUsed(mid) >= 2;
        Action spendTower=null;
        int towerPrice=0;
        if (tower)
        {
            var message=DailyHandlerContract.TowerSweep(this,mid,row,out extraRun,out towerPrice,out spendTower);
            if (message!=null) return Error(400,message);
        }
        int energy = Math.Clamp(balance,0,price);
        if (!confirmed && (extraRun || energy < price))
            return Error(400,"次数或速通能量不足，请确认再次速通费用");
        int runPrice = tower ? towerPrice : Nightmare(mid)
            ? ReadInt(FeatureRow("DungeonTreasureShare",1400200),"purchaseTicket",0)
            : ReadInt(FeatureRow("Dungeon",mid),"consume_count",0);
        int energyRate = ReadInt(FeatureRow("Common",1),"sweepEnergyTicket",2);
        if ((extraRun && runPrice <= 0) || energyRate <= 0) return Error(400,"速通价格配置无效");
        int tickets = checked((extraRun ? runPrice : 0) + (price-energy)*energyRate);
        int wallet = GetMoney("ticket");
        if (tickets > wallet) return Error(400,"点券不足");
        var drops=new JsonArray();
        foreach(int id in StageNumbers(row["dropId"]))
            if(dropCatalog.TryGet(id,out var def)) AddDropValues(drops,0,0,def,(uint)Random.Shared.Next());
        if(drops.Count==0) return Error(400,"未生成奖励，未扣除能量");
        if (Elite(mid))
        {
            // Keep the configured total, reserve one of each base material, then roll independently.
            var materials = StageNumbers(row["showItem"]).Take(3).ToArray();
            var pool = drops.OfType<JsonObject>().Where(x => x["type"]?.ToString()=="item"
                && materials.Contains(ReadInt(x,"subType",0))).ToArray();
            if (materials.Length == 3 && pool.Length >= 3)
            {
                var counts = new[] {1,1,1};
                for (int i=3; i<pool.Length; i++) counts[Random.Shared.Next(3)]++;
                foreach (var item in pool) drops.Remove(item);
                for (int i=0; i<3; i++)
                    drops.Insert(i,CreateDrop(i,0,0,"item",materials[i].ToString(),counts[i]));
            }
        }
        var give=new JsonArray();
        foreach(var group in drops.OfType<JsonObject>().GroupBy(x => (Type:x["type"].ToString(), Id:x["subType"].ToString())))
        {
            if (group.Key.Type is not ("coin" or "item"))
            {
                foreach (var individual in group)
                {
                    var obj = ApplyDropGive(individual);
                    obj["id"] ??= ReadInt(obj,"subType",0);
                    give.Add(obj);
                }
                continue;
            }
            var drop = group.First().DeepClone().AsObject();
            drop["count"] = group.Sum(x => ReadInt(x,"count",1));
            var reward=ApplyDropGive(drop);
            if (reward["type"]?.ToString()!="coin") reward["id"] ??= ReadInt(reward,"subType",0);
            give.Add(reward);
        }
        ShareStageExperience(give);
        var consume = new JsonArray();
        if (energy > 0)
        {
            info["sweepEnergy"]=balance-energy;
            consume.Add(new JsonObject { ["type"]="coin", ["subType"]="sweepEnergy", ["count"]=energy });
        }
        if (tickets > 0)
        {
            SetMoney("ticket",wallet-tickets);
            consume.Add(new JsonObject { ["type"]="coin", ["subType"]="ticket", ["count"]=tickets });
        }
        if (tower)
        {
            spendTower();
            record=StageRecord(mid>=700101 ? 700101 : mid>=400101 ? 400101 : mid==300113 ? 300113 : mid>=300101 ? 300101 : 100011);
        }
        else if (!extraRun) SpendStageRun(mid);
        Save();
        var result=new JsonObject { ["code"]=200,["give"]=give,["dungeon"]=record.DeepClone(),
            ["consume"]=consume, ["ticket"]=wallet-tickets, ["sweepEnergy"]=balance-energy };
        StageCounters(result);
        return result;
    }
}
