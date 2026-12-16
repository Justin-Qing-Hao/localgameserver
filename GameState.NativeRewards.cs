using System;
using System.Linq;
using System.IO;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
    private JsonObject CurrentConfig(string name)
    {
        string key="native/"+name;
        if(!featureTables.TryGetValue(key,out var rows))
            featureTables[key]=rows=JsonNode.Parse(File.ReadAllText(Path.Combine(featureConfigRoot,"cg1_20261214_1_newConfig",name+".json"))).AsObject();
        return rows;
    }

    private int TotalPoints => (int)Math.Min(int.MaxValue,100L*ReadInt(user,"totalRechargeMoney",ReadInt(user,"rechargeMoney",0)));
    private string[] Tiers => CurrentConfig("Common")["1"]["totalRecharge"].ToString().Split(';');

    private JsonObject FirstProgress()
    {
        return new JsonObject{["id"]=FirstRecharge.ActivityId(this),["ticket"]=TotalPoints,
            ["status"]=FirstRecharge.Claimed(this)?2:TotalPoints>0?1:0};
    }

    internal JsonObject NativeProgress()
    {
        return new JsonObject{[FirstRecharge.ActivityId(this).ToString()]=FirstProgress()};
    }

    internal void DecorateRewards(JsonObject entry)
    {
        entry["rechargeActivity"] ??= new JsonObject();
        var activities=entry["rechargeActivity"].AsObject();
        foreach(var key in Tiers) activities.Remove(key);
        activities[FirstRecharge.ActivityId(this).ToString()]=FirstProgress();
    }

    private JsonObject NativeAction(string route,JsonObject q)
    {
        if(route=="scene.itemHandler.sellObject" && q["type"]?.ToString()=="item")
        {
            int id=ReadInt(q,"id",0),count=ReadInt(q,"count",0);
            var prop=FeatureRow("Prop",id);
            int price=ReadInt(prop,"price",0);
            if(activeCopy!=null || q["mode"]!=null || ReadInt(prop,"isSell",0)!=1 || price<1)
                return Error(400,"该物品当前无法出售");
            if(count<=0 || count>GetBagItemCount(id))return Error(400,"出售数量无效");
            long value=(long)price*count;
            if(value+GetMoney("spirit")>int.MaxValue)return Error(400,"灵魂数量已达上限");
            ConsumeBagItem(id,count);
            SetMoney("spirit",GetMoney("spirit")+(int)value);
            Save();
            return new JsonObject{["code"]=200,["id"]=id.ToString(),["type"]="item",["count"]=count,
                ["give"]=new JsonArray(new JsonObject{["type"]="coin",["subType"]="spirit",["count"]=(int)value})};
        }
        if(route=="scene.itemHandler.useItem")return UseConfigured(q);
        if(route=="scene.characterHandler.setShowFashion")
        {
            int index=ReadInt(q,"index",0),show=ReadInt(q,"show",-1);
            if(index is <0 or >1 || show is not (0 or 1) || info["p"+(index+1)] is not JsonObject role)
                return Error(400,"时装显示参数无效");
            role["showFashion"]=show;
            if(index==0) SaveActiveRoleLoadout(role);
            Save();
            return new JsonObject{["code"]=200,["show"]=show,["index"]=index};
        }
        if(route=="scene.shopHandler.buy" && CurrentConfig("Shop")[ReadInt(q,"shopId",0).ToString()] is JsonObject shop && ReadInt(shop,"type",0)==33)
            return Error(400,"活动已关闭");
        if(route is not ("scene.activityHandler.getRechargeActivityReward" or "scene.activityHandler.getActivityReward"))return null;
        int active=ReadInt(q,"activeId",ReadInt(q,"id",0));
        var tiers=Tiers;
        var rows=CurrentConfig("RechargeActivity");
        bool free=active==ReadInt(rows[tiers[0]].AsObject(),"type",0);
        if(route=="scene.activityHandler.getActivityReward" && !free)return null;
        if(free || active!=FirstRecharge.ActivityId(this))return Error(400,"活动已关闭");
        string key=active.ToString();
        var progress=FirstProgress();
        if((int)progress["status"]!=1)return Error(400,(int)progress["status"]==2?"已领取":"尚未达到充值条件");
        int choice=ReadInt(q,"i",0);
        if(choice is not (0 or 1))return Error(400,"奖励选择无效");
        var reward=rows[key][choice==0?"rewardId":"rewardId2"];
        if(reward==null)return Error(400,"奖励不存在");
        var give=PlanReward(reward.ToString(),1);
        if(give==null)return Error(400,"奖励配置异常");
        GrantPlan(give);
        user["firstRechargeClaimed"]=1;
        user["__firstItemsDelivered"]=true;
        Save();
        return new JsonObject{["code"]=200,["activeId"]=active,["cnt"]=1,["give"]=give,["consume"]=new JsonArray(),["rechargeActivity"]=FirstProgress()};
    }

    private void RepairFirstItems()
    {
        if(!FirstRecharge.Claimed(this) || user["__firstItemsDelivered"]!=null ||
           ReadInt(user,"recordCount",0)!=1 || TotalPoints<=0)return;
        var plan=PlanReward("4218",1);
        if(plan==null)return;
        foreach(JsonObject reward in plan)
        {
            int missing=(int)reward["count"]-GetBagItemCount((int)reward["subType"]);
            if(missing<=0)continue;
            reward["count"]=missing;
            AddGiveToBag(reward);
        }
        user["__firstItemsDelivered"]=true;
    }

    private JsonObject UseConfigured(JsonObject q)
    {
        int id=ReadInt(q,"id",ReadInt(q,"itemId",0));
        var row=CurrentConfig("Prop")[id.ToString()] as JsonObject;
        if(row==null)return null;
        string kind=ReadString(row,"attributeT1",""),mode=ReadString(row,"attributeT2","");
        if(!((kind=="rewardId" && mode is "userChoose" or "direct" or "weight") ||
            (kind=="item" && mode=="weight") || (kind=="coin" && mode=="direct")))return null;
        int count=ReadInt(q,"count",ReadInt(q,"num",1)),index=ReadInt(q,"index",0);
        if(index is <0 or >1 || info["p"+(index+1)] is not JsonObject role || count<1 || count>999 ||
           ReadInt(row,"isUse",0)!=1 || count>1 && ReadInt(row,"isBatch",0)!=1 ||
           GetBagItemCount(id)<count)return Error(400,"道具数量或使用条件不符");
        int required=ReadInt(row,"roleConditions",0);
        if(ReadInt(role,"level",1)<ReadInt(row,"userLevel",1) || required>0 && ReadInt(role,"charId",0)%10!=required)
            return Error(400,"角色或等级不符合要求");
        string[] ids=ReadString(row,"attributeV1","").Split(';');
        string[] values=ReadString(row,"attributeV2","").Split(';');
        var give=new JsonArray();
        if(kind=="coin")
        {
            if(ids.Length!=1 || ids[0] is not ("spirit" or "fairyMoney" or "yuanbao" or "haloMoney" or "energy" or "sweepEnergy" or "exp") ||
               !int.TryParse(values[0],out int n) || n<1 || index==1 && ids[0]=="exp")return null;
            give.Add(new JsonObject{["type"]="coin",["subType"]=ids[0],["count"]=checked(n*count)});
        }
        else
        {
            var weights=values.Select(x=>int.TryParse(x,out int n)?n:0).ToArray();
            if(mode=="weight" && (weights.Length!=ids.Length || weights.Any(x=>x<0) || weights.Sum()==0))return Error(400,"随机奖励配置异常");
            for(int k=0;k<count;k++)
            {
                int selected=ReadInt(q,"userChoose",-1);
                if(mode=="direct" && ids.Length==1)selected=0;
                if(mode=="weight")
                {
                    int roll=Random.Shared.Next(weights.Sum());
                    selected=0;
                    while(roll>=weights[selected])roll-=weights[selected++];
                }
                if(selected<0 || selected>=ids.Length || !int.TryParse(ids[selected],out int target) || target<=0)
                    return Error(400,"请选择有效的奖励");
                if(kind=="item")give.Add(new JsonObject{["type"]="item",["subType"]=target,["count"]=1});
                else
                {
                    var plan=PlanReward(ids[selected],1);
                    if(plan==null)return Error(400,"该奖励暂不支持，未扣物");
                    foreach(var g in plan)give.Add(g.DeepClone());
                }
            }
        }
        ConsumeBagItem(id,count);
        GrantPlan(give);
        Save();
        return new JsonObject{["code"]=200,["give"]=give,["consume"]=new JsonArray(new JsonObject{["type"]="item",["subType"]=id,["count"]=count})};
    }

    private JsonArray PlanReward(string id,int times)
    {
        var row=CurrentConfig("Reward")[id] as JsonObject;
        if(row==null)return null;
        string[] types=ReadString(row,"type","").Split(';'),ids=ReadString(row,"subType","").Split(';'),counts=ReadString(row,"count","").Split(';');
        if(types.Length!=ids.Length || types.Length!=counts.Length)return null;
        var plan=new JsonArray();
        for(int i=0;i<types.Length;i++)
        {
            var names=ids[i].Split(',');
            var amounts=counts[i].Split(',');
            if(names.Length!=amounts.Length)return null;
            for(int j=0;j<names.Length;j++)
            {
                if(!int.TryParse(amounts[j],out int n)||n<1)return null;
                n=checked(n*times);
                string type=types[i],name=names[j];
                if(type=="coin")
                {
                    if(name is not ("baoquan" or "fairyMoney" or "spirit" or "yuanbao" or "ticket" or "haloMoney" or "exp" or "energy" or "sweepEnergy"))return null;
                    plan.Add(new JsonObject{["type"]=type,["subType"]=name,["count"]=n});
                }
                else
                {
                    if(type is not ("equipment" or "fashion" or "item") || !int.TryParse(name,out int item) || item<=0)return null;
                    if(type!="item" && n>500)return null;
                    for(int k=0;k<(type=="item"?1:n);k++)
                        plan.Add(new JsonObject{["type"]=type,["subType"]=item,["count"]=type=="item"?n:1});
                }
            }
        }
        return plan;
    }

    private void GrantPlan(JsonArray plan)
    {
        foreach(JsonObject g in plan)
        {
            if(g["type"].ToString()!="coin"){AddGiveToBag(g);continue;}
            string key=g["subType"].ToString();
            int n=(int)g["count"];
            if(key=="exp")ApplyDropGive(g);
            else if(key is "energy" or "sweepEnergy")info[key]=checked(ReadInt(info,key,0)+n);
            else SetMoney(key,checked(GetMoney(key)+n));
        }
    }
}
