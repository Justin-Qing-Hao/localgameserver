#nullable enable annotations
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class StageModule
{
    // A card draw belongs only to the most recent successful settlement.
    private sealed record StageCards(int Slot, string Record, int[] Items, int[] Weights, int Key, int[] Costs)
    {
        internal int Opened;
    }

    private StageCards? stageCards;

    private static int[] StageNumbers(JsonNode? field) =>
        (field?.ToString() ?? "").Split(new[]{';',','}, StringSplitOptions.RemoveEmptyEntries)
            .Select(x => int.TryParse(x, out int v) ? v : -1).ToArray();

    private JsonObject NightmareTreasure(JsonObject request, bool pickup)
    {
        if (game.activeCopy?["drops"] is not JsonArray drops || !StageSessionGuard.Matches(game))
            return Error(400, "关卡已结束");
        int mid = ReadInt(game.activeCopy, "mid", 0);
        bool wild=WildStage(mid);
        if (!wild && ReadInt(game.FeatureRow("Dungeon", mid), "difficult", 0) != 2)
            return Error(400, "当前关卡没有噩梦宝箱");
        if (pickup)
        {
            int index = ReadInt(request, "i", -1);
            if (index < 0 || index >= drops.Count) return Error(400, "掉落编号无效");
            return SyncDropInfo(new JsonObject { ["index"] = index });
        }
        // Keep one set of drop indices for pickups and automatic settlement.
        if (game.activeCopy["treasureStart"] == null)
        {
            int left=wild?WildCount():1;
            var materials=wild ? StageNumbers(game.FeatureRow("Dungeon",mid)?["showItemIds"]).Distinct().ToArray() : Array.Empty<int>();
            if(wild && (materials.Length!=6 || materials.Any(id=>id<101045001 || id>101045999)))
                return Error(400,"蛮荒材料配置不完整");
            game.activeCopy["treasureStart"] = drops.Count;
            if(!wild)
            {
                foreach (int id in StageNumbers(game.FeatureRow("DungeonGrade",mid)?["treasureDropId"]))
                    if (game.dropCatalog.TryGet(id, out var row))
                        AddDropValues(drops, 8998, 0, row, StableHash(mid, ReadInt(game.activeCopy,"rnd",0), id));
            }
            else if(left>0)
            {
                foreach(int id in materials) drops.Add(CreateDrop(drops.Count,8998,0,"item",id.ToString(),20));
                game.info["wildRemaining"]=left-1;
                game.Save();
            }
        }
        int start = ReadInt(game.activeCopy, "treasureStart", drops.Count);
        var result = new JsonArray();
        for (int i = start; i < drops.Count; i++) result.Add(drops[i]?.DeepClone());
        var reply = new JsonObject { ["code"] = 200, ["drop"] = result };
        StageCounters(reply,wild?0:1);
        return reply;
    }

    private void PrepareStageCards(int mid, JsonObject result)
    {
        stageCards = null;
        if (ReadInt(result, "win", 0) != 1 || ReadInt(game.FeatureRow("Dungeon", mid), "difficult", 0) is not (1 or 2)) return;
        var grade = game.FeatureRow("DungeonGrade", mid);
        int star = ReadInt(result, "star", 0);
        if (grade == null || star is < 1 or > 3) return;
        var items = StageNumbers(grade["propId_" + star]);
        var weights = StageNumbers(grade["weight_" + star]);
        var costs = StageNumbers(grade["treasureItemNum"]);
        if (items.Length is < 1 or > 4 || items.Length != weights.Length || items.Any(x => x <= 0)
            || weights.Any(x => x < 0) || weights.Sum() <= 0 || costs.Length == 0 || costs.Any(x => x < 0)) return;
        stageCards = new StageCards(game.activeRecordIndex, game.user["records"][game.activeRecordIndex]["_id"].ToString(),
            items, weights, ReadInt(grade,"treasureItemId",0), costs);
    }

    private JsonObject StageCard(bool draw)
    {
        var cards = stageCards;
        if (cards == null || game.activeCopy != null || game.activeRecordIndex != cards.Slot ||
            game.user["records"]?[cards.Slot]?["_id"]?.ToString() != cards.Record)
            return draw ? Error(400, "没有可领取的通关奖励") : new JsonObject { ["code"]=200, ["items"]=new JsonArray() };
        if (!draw) return new JsonObject { ["code"]=200, ["items"]=new JsonArray(cards.Items.Select(i => (JsonNode)JsonValue.Create(i)).ToArray()) };
        if (cards.Opened >= Math.Min(4, cards.Costs.Length)) return Error(400, "宝箱次数已用完");
        int cost = cards.Costs[cards.Opened];
        var consume = new JsonArray();
        if (cost > 0)
        {
            if (cards.Key <= 0 || game.Inventory.Count(cards.Key) < cost) return Error(400, "开箱道具不足");
            game.Inventory.Consume(cards.Key, cost);
            consume.Add(new JsonObject { ["type"]="item", ["subType"]=cards.Key, ["count"]=cost });
        }
        int roll = Random.Shared.Next(cards.Weights.Sum());
        int index = 0;
        while (roll >= cards.Weights[index])
        {
            roll -= cards.Weights[index];
            index++;
        }
        var give = game.Rewards.GrantDrop(new JsonObject { ["type"]="item", ["subType"]=cards.Items[index], ["count"]=1 });
        game.Save();
        cards.Opened++;
        return new JsonObject { ["code"]=200, ["give"]=new JsonArray(give), ["consume"]=consume };
    }
}
