using System;
using System.IO;
using System.Text.Json.Nodes;
using static GameState;

/// <summary>负责入账与组装客户端 give。调用方保留资格、容量、费用校验和整次请求的保存边界。</summary>
internal sealed class RewardService(GameState state)
{
    internal void Grant(JsonObject give)
    {
        string type = ReadString(give, "type", "item");
        int id = ReadInt(give, "subType", ReadInt(give, "id", 0));
        int count = Math.Max(1, ReadInt(give, "count", 1));
        switch (type)
        {
            case "coin":
                GrantCoin(ReadString(give, "subType", ""), count);
                break;
            case "item":
                state.Inventory.AddItem(id, count);
                break;
            case "petElf":
                foreach (var field in MarketplaceSpecialGrant.Grant(state, type, id))
                    give[field.Key] = field.Value?.DeepClone();
                break;
            case "formationFlag":
                var flag = ExtraEquipmentGrants.Grant(state, type, id);
                give["entityId"] = flag["entityId"].DeepClone();
                give["data"] = flag["data"].DeepClone();
                break;
            default:
                state.Inventory.AddEntity(give, type, id, count);
                break;
        }
    }

    internal void GrantCoin(string kind, int count)
    {
        if (kind == "exp")
        {
            if (state.info["p1"] is JsonObject role) state.AddRoleExperience(role, count);
        }
        else state.Wallet.Credit(kind, count);
    }

    internal JsonObject GrantDrop(JsonObject drop)
    {
        var give = new JsonObject
        {
            ["type"] = ReadString(drop, "type", "item"),
            ["subType"] = ReadString(drop, "subType", ""),
            ["count"] = Math.Max(1, ReadInt(drop, "count", 1))
        };
        Grant(give);
        if (state.info["p1"] is JsonObject role)
        {
            state.SaveActiveRoleLoadout(role);
            state.UpdateActiveRecordSummary(role);
        }
        return give;
    }

    // 普通商店沿用精简回包。商城还需带消耗品分类、完整实体及专属装备字段。
    internal JsonArray GrantPurchase(JsonObject row, int count, bool fullMall)
    {
        var result = new JsonArray();
        string type = ReadString(row, "sell_type", "");
        int id = GameConfigService.Integer(row["sell_subType"]);
        int total = checked(GameConfigService.Integer(row["sell_count"]) * count);
        if (total <= 0) throw new InvalidDataException("商品发放数量无效");
        if (type == "item") result.Add(GrantItem(id, total, fullMall));
        else
            for (int i = 0; i < total; i++)
                result.Add(GrantProduct(type, id, row["id"]?.ToString(), fullMall));

        if (ReadString(row, "song_type", "") == "item")
            result.Add(GrantItem(GameConfigService.Integer(row["song_subType"]),
                checked(GameConfigService.Integer(row["song_count"]) * count), fullMall));
        return result;
    }

    private JsonObject GrantItem(int id, int count, bool fullMall)
    {
        var give = new JsonObject { ["type"] = "item", ["subType"] = id, ["count"] = count };
        if (fullMall)
        {
            var prop = state.Config.Game("Prop")[id.ToString()] as JsonObject
                ?? throw new InvalidDataException($"找不到商品道具 {id}");
            give["isConsume"] = GameConfigService.Integer(prop["isConsume"], 0);
        }
        state.Inventory.AddItem(id, count);
        return give;
    }

    private JsonObject GrantProduct(string type, int id, string sku, bool fullMall)
    {
        if (fullMall)
        {
            switch (type)
            {
                case "amulet": return RelicLifecycle.Grant(state, id);
                case "rune" or "formationFlag": return ExtraEquipmentGrants.Grant(state, type, id);
                case "pet" or "wing" or "petElf": return MarketplaceSpecialGrant.Grant(state, type, id);
            }
        }

        var give = new JsonObject
        {
            ["type"] = type, ["subType"] = id, ["count"] = 1, ["entityId"] = $"mall_{sku}_{Guid.NewGuid():N}"
        };
        Grant(give);
        if (!fullMall) return give;
        if (state.info["bag"]?[BagKeyForType(type)]?[give["entityId"].ToString()] is not JsonObject entity)
            throw new InvalidDataException("商品未进入背包");
        give["data"] = entity.DeepClone();
        foreach (var field in entity)
            if (field.Key is not ("type" or "subType" or "count"))
                give[field.Key] = field.Value?.DeepClone();
        return give;
    }
}
