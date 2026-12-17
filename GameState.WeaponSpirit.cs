using System;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
    internal JsonObject UpdateWeaponSpirit(JsonObject request, bool visibility)
    {
        int index = ReadInt(request, "index", 0);
        if (index is < 0 or > 1 || info[index == 0 ? "p1" : "p2"] is not JsonObject role ||
            ReadInt(role,"charId",0) <= 0 || info["bag"] is not JsonObject bag)
            return Error(400, "请选择有效角色");
        if (visibility)
        {
            int show = ReadInt(request,"show",-1);
            if (show is not (0 or 1)) return Error(400,"显隐参数无效");
            role["showWeaponSpirit"] = show;
            SaveActiveRoleLoadout(role);
            Save();
            return new JsonObject { ["code"]=200, ["index"]=index, ["show"]=show };
        }

        int id = ReadInt(request,"id",0);
        var row = FeatureRow("WeaponSpirit",id);
        if (row == null) return Error(400,"器灵配置不存在");
        int original = ReadInt(row,"series",0);
        var storage = bag["weaponSpirit"] as JsonObject ?? new JsonObject();
        bool Matches(JsonObject item) => item != null &&
            FeatureRow("WeaponSpirit",ReadInt(item,"id",0))?["series"]?.ToString()==original.ToString();
        var equipped = role["equipments"]?["weaponSpirit"] as JsonObject;
        var owned = Matches(equipped) ? equipped : storage.Select(x=>x.Value).OfType<JsonObject>()
            .FirstOrDefault(x=>ReadInt(x,"index",0)==index && Matches(x));
        if (owned == null && ReadInt(row,"lv",0)!=1 || owned!=null && ReadInt(owned,"id",0)!=id)
            return Error(400,"器灵阶数已变化，请重新选择");
        int targetId = owned==null ? id : Convert.ToInt32(ReadDouble(row,"nextId",0));
        var target = FeatureRow("WeaponSpirit",targetId);
        if (target == null || ReadInt(target,"series",0)!=original)
            return Error(400,"器灵已满阶");
        int material=ReadInt(target,"openSubType",0), cost=ReadInt(target,"openCount",0);
        if (target["openType"]?.ToString()!="item" || material<=0 || cost<=0)
            return Error(400,"器灵消耗配置异常");
        if (GetBagItemCount(material)<cost) return Error(400,"器灵材料不足");
        string entity=owned?["entityId"]?.ToString() ?? $"local_ws_{Guid.NewGuid():N}";
        var item=owned ?? new JsonObject { ["entityId"]=entity, ["type"]="weaponSpirit",
            ["part"]="weaponSpirit", ["count"]=1, ["index"]=index };
        foreach (string key in PowerAttributeNames)
            item[key]=Convert.ToInt32(ReadDouble(target,key,0));
        foreach (string key in new[]{"id","originalId","quality","skillId","resourceId","buffSceneId","lv","series"})
            item[key]=Convert.ToInt32(ReadDouble(target,key,0));
        item["id"]=targetId;
        item["level"]=ReadInt(target,"lv",1);
        ConsumeBagItem(material,cost);
        var give=new JsonArray();
        if (owned==null)
        {
            if (bag["weaponSpirit"]==null) bag["weaponSpirit"]=storage;
            storage[entity]=item;
            var reward=item.DeepClone().AsObject();
            reward["subType"]=id;
            reward["data"]=item.DeepClone();
            give.Add(reward);
        }
        if (ReferenceEquals(item,equipped)) SaveActiveRoleLoadout(role);
        var result=GiftHandlerContract.Power(this);
        result["weaponSpirit"]=item.DeepClone();
        result["give"]=give;
        result["consume"]=new JsonArray(new JsonObject{["type"]="item",["subType"]=material,["count"]=cost});
        Save();
        return result;
    }
}