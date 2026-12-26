using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.Json.Nodes;
using static GameState;

/// <summary>按道具编号跨堆叠计数和扣除。装备等独立物品则按实体编号存放。</summary>
internal sealed class InventoryService(GameState state)
{
    private JsonObject Items => state.info["bag"]?["item"] as JsonObject;

    internal int Count(int id)
    {
        if (id <= 0 || Items is not JsonObject items) return 0;
        int total = 0;
        foreach (var pair in items)
            if (pair.Value is JsonObject item && ReadInt(item, "id", 0) == id)
                total = checked(total + Math.Max(0, ReadInt(item, "count", 0)));
        return total;
    }

    internal void Consume(int id, int count)
    {
        if (count < 0) throw new ArgumentOutOfRangeException(nameof(count));
        if (count == 0) return;
        // 旧存档同一道具可能分为多堆。先校验总量，失败时不改动任何堆叠。
        if (Count(id) < count) throw new InvalidOperationException($"道具 {id} 数量不足");
        var items = Items;
        foreach (var pair in items.ToArray())
        {
            if (pair.Value is not JsonObject item || ReadInt(item, "id", 0) != id) continue;
            int available = Math.Max(0, ReadInt(item, "count", 0));
            int take = Math.Min(count, available);
            if (take == available) items.Remove(pair.Key);
            else item["count"] = available - take;
            count -= take;
            if (count == 0) return;
        }
    }

    private JsonObject Bucket(string type)
    {
        var bag = state.info["bag"] ??= CreateBag();
        return (bag[BagKeyForType(type)] ??= new JsonObject()).AsObject();
    }

    internal void AddItem(int id, int count)
    {
        if (id <= 0 || count <= 0) throw new ArgumentOutOfRangeException(id <= 0 ? nameof(id) : nameof(count));
        if (Count(id) > int.MaxValue - count) throw new OverflowException($"道具 {id} 数量已达上限");
        var items = Bucket("item");
        string key = $"local_item_{id}";
        if (items[key] is JsonObject stack)
            stack["count"] = checked(ReadInt(stack, "count", 0) + count);
        else
            items[key] = new JsonObject
            {
                ["id"] = id, ["entityId"] = key, ["type"] = "item", ["part"] = "item", ["count"] = count
            };
    }

    internal void AddEntity(JsonObject give, string type, int id, int count)
    {
        state.CreateInventoryEntity(give, Bucket(type), type, id, count);
        if (type == "equipment") EquipmentContract.NormalizeGrant(state, give);
    }

    // 兑换商品时先扣除材料再计入产物，使用兑换后的总量判断是否还有空格。
    internal string CheckItemCapacity(Dictionary<int, long> quantities, JsonObject props)
    {
        if (state.info["bag"] is not JsonObject bag) return "背包状态不可用";
        int materials = 0, consumables = 0;
        foreach (var (id, quantity) in quantities)
        {
            if (quantity < 0 || quantity > int.MaxValue) return "物品数量已达上限";
            if (quantity == 0) continue;
            if (GameConfigService.Integer(props[id.ToString()]?["isConsume"], 0) == 1) consumables++;
            else materials++;
        }
        return materials > GameConfigService.Integer(bag["itemBagMax"], 500) ||
            consumables > GameConfigService.Integer(bag["consumablesBagMax"], 500)
            ? "材料或消耗品背包空间不足" : null;
    }

    // 按整笔订单计算需要的新格数，赠品也要计算。时光商店只校验 item，普通商城还合并 cardItem。
    internal string CheckPurchase(JsonArray rows, JsonArray counts, bool fullMall)
    {
        if (state.info["bag"] is not JsonObject bag) return "背包状态不可用";
        var products = new Dictionary<int, long>();
        var entities = new Dictionary<string, long>();
        for (int i = 0; i < rows.Count; i++)
        {
            var row = rows[i].AsObject();
            string type = ReadString(row, "sell_type", "");
            int quantity = GameConfigService.Integer(counts[i]);
            long units = (long)GameConfigService.Integer(row["sell_count"]) * quantity;
            if (type == "item")
                Add(products, GameConfigService.Integer(row["sell_subType"]), units);
            else
                Add(entities, BagKeyForType(type), units);
            if (ReadString(row, "song_type", "") == "item")
                Add(products, GameConfigService.Integer(row["song_subType"]), (long)GameConfigService.Integer(row["song_count"]) * quantity);
        }
        foreach (var (key, needed) in entities)
        {
            int limit = GameConfigService.Integer(bag[key + "BagMax"], key == "pet" ? 200 : 500);
            if (((bag[key] as JsonObject)?.Count ?? 0) + needed > limit)
                return "对应背包空间不足，请先整理背包";
        }

        var owned = new Dictionary<int, long>();
        void Collect(JsonObject bucket)
        {
            if (bucket == null) return;
            foreach (var pair in bucket)
            {
                if (pair.Value is not JsonObject item) continue;
                int quantity = GameConfigService.Integer(item["count"], 0);
                if (quantity > 0) Add(owned, GameConfigService.Integer(item["id"]), quantity);
            }
        }
        Collect(bag["item"] as JsonObject);
        if (fullMall) Collect(bag["cardItem"] as JsonObject);

        var props = fullMall ? state.Config.Game("Prop") : state.Config.Server("Prop");
        bool Consumable(int id) => GameConfigService.Integer(props[id.ToString()]?["isConsume"], 0) == 1;
        int consumables = owned.Keys.Count(Consumable);
        int materials = owned.Count - consumables;
        int maxItems = GameConfigService.Integer(bag["itemBagMax"], 500);
        int maxConsumables = GameConfigService.Integer(bag["consumablesBagMax"], 500);
        // 旧档如果已超容量，商城仍允许给原有道具叠加数量。
        if (fullMall)
        {
            maxItems = Math.Max(maxItems, materials);
            maxConsumables = Math.Max(maxConsumables, consumables);
        }
        foreach (var (id, count) in products)
        {
            long existing = owned.GetValueOrDefault(id);
            if (existing + count > int.MaxValue)
                return "物品数量已达上限";
            if (existing > 0) continue;
            if (Consumable(id)) consumables++;
            else materials++;
        }
        return materials > maxItems || consumables > maxConsumables ? "材料或消耗品背包空间不足" : null;

        static void Add<T>(Dictionary<T, long> sums, T key, long count) =>
            sums[key] = checked(sums.GetValueOrDefault(key) + count);
    }
}
