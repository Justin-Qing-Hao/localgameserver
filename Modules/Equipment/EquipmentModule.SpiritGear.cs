using System;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class EquipmentModule
{
    private JsonObject SpiritLoadout(int index) =>
        index is 0 or 1 ? game.info["p" + (index + 1)]?["equipments"] as JsonObject : null;

    // 穿脱、确认洗练和部位成长统一使用人物面板的计算结果。power 始终是主角，fightPower 对应操作角色。
    private void RefreshSpiritPower(JsonObject reply, string part, int index)
    {
        if (EquipmentContract.IsSpiritSlot(part) && index is 0 or 1 && ReadInt(reply, "code", 0) == 200)
            game.Power.Refresh().Attach(reply, index + 1);
    }

    private JsonObject SetShowNewEquip(JsonObject request)
    {
        int index = ReadInt(request, "index", 0);
        int show = ReadInt(request, "show", -1);
        var gear = SpiritLoadout(index);
        if (gear == null || show is not (0 or 1)) return Error(400, "装备页无效");
        gear["showNewEquip"] = show;
        game.SaveEquipmentMutation();
        return new JsonObject { ["code"] = 200, ["index"] = index, ["show"] = show };
    }

    // 进度属于角色的部位，换装不迁移到背包。先在副本试算，校验通过后才扣料并写回。
    private static JsonObject CopyPart(JsonObject gear, string part) =>
        gear["strengthPart"]?[part]?.DeepClone() as JsonObject ?? new JsonObject { ["lv"] = 0, ["exp"] = 0 };

    private JsonObject StrengthPart(JsonObject request)
    {
        int index = ReadInt(request, "index", 0);
        var gear = SpiritLoadout(index);
        string part = ReadString(request, "part", "");
        string color = ReadString(request, "orvPart", "");
        bool orb = color.Length != 0;
        int id = ReadInt(request, "itemId", 0);
        int count = GameConfigService.Integer(request["count"]);
        if (gear == null || !EquipmentContract.IsSpiritSlot(part) || gear[part] is not JsonObject worn)
            return Error(400, "请先穿戴对应部位的灵装");
        var stone = game.Config.Game("Equ2Refine")[id.ToString()] as JsonObject;
        if (ReadInt(stone, "type", 0) != (orb ? 2 : 1) ||
            (!orb && Array.IndexOf(ReadString(stone, "part", "").Split(';'), part) < 0))
            return Error(400, "强化材料与部位不匹配");
        if (count < 1 || count > game.Inventory.Count(id)) return Error(400, "强化材料不足");

        var progress = CopyPart(gear, part);
        var target = progress;
        int maxLevel = ReadInt(game.Config.Game("Equipment")[worn["id"].ToString()] as JsonObject, "refineMax", 0);
        if (orb)
        {
            if (color is not ("orvRed" or "orvYellow" or "orvBlue") || progress[color] is not JsonObject socket ||
                game.Config.Game("SpiritOrbAtt")[ReadInt(socket, "orvId", 0).ToString()] is not JsonObject row ||
                ReadString(row, "part", "") != color) return Error(400, "请先镶嵌对应灵玉");
            target = socket;
            maxLevel = ReadInt(row, "maxLevel", 0);
        }
        int level = ReadInt(target, "lv", 0);
        int exp = ReadInt(target, "exp", 0);
        int unit = ReadInt(stone, "exp", 0);
        long cost = 0;
        var levels = game.Config.Game("Equ2RefineExp");
        // 每颗按投入时的下一等级计价，跨级后按新价格继续，满级拒绝多投。
        for (int i = 0; i < count; i++)
        {
            if (level >= maxLevel) return Error(400, "强化数量超过满级所需");
            var next = levels[((orb ? 2000 : 1000) + level + 1).ToString()] as JsonObject;
            int need = ReadInt(next, "exp", 0);
            int price = ReadInt(next, "spirit", -1);
            if (unit <= 0 || need <= 0 || price < 0) return Error(400, "强化等级配置缺失");
            cost += price;
            exp += unit;
            if (exp >= need) { exp -= need; level++; }
        }
        if (cost > game.Wallet.Spirit) return Error(400, "灵魂不足");
        target["lv"] = level;
        target["exp"] = level == maxLevel ? 0 : exp;
        var consume = new JsonArray { SpiritItem(id, count) };
        game.Inventory.Consume(id, count);
        if (cost > 0)
        {
            game.Wallet.SetSpirit(game.Wallet.Spirit - cost);
            consume.Add(new JsonObject { ["type"] = "coin", ["subType"] = "spirit", ["count"] = cost });
        }
        var result = SaveSpiritPart(gear, index, part, progress, consume, new JsonArray());
        if (orb) result["orvPart"] = color;
        return result;
    }

    private static JsonObject SpiritItem(int id, int count) =>
        new() { ["type"] = "item", ["subType"] = id, ["count"] = count };

    private JsonObject ToggleSpiritOrb(JsonObject request)
    {
        int index = ReadInt(request, "index", 0);
        var gear = SpiritLoadout(index);
        string part = ReadString(request, "part", "");
        int id = ReadInt(request, "itemId", 0);
        if (gear == null || part is not ("armor_1" or "helmet_1" or "weapon_1") ||
            game.Config.Game("SpiritOrbAtt")[id.ToString()] is not JsonObject row)
            return Error(400, "灵玉或镶嵌部位无效");
        string color = ReadString(row, "part", "");
        var progress = CopyPart(gear, part);
        var socket = (progress[color] ??= new JsonObject { ["lv"] = 0, ["exp"] = 0 }).AsObject();
        int previous = ReadInt(socket, "orvId", 0);
        // 新客户端显式标明拖入或卸下，避免重复投递同一操作时意外反转。
        if (request.ContainsKey("isDown") && ReadInt(request, "isDown", -1) != (previous == id ? 1 : 0))
            return Error(400, "灵玉槽状态已变化，请重新选择");
        var consume = new JsonArray();
        var give = new JsonArray();
        // 卸下只清除玉的编号，槽等级与经验保留。
        if (id != previous)
        {
            if (game.Inventory.Count(id) < 1) return Error(400, "灵玉不足");
            game.Inventory.Consume(id, 1);
            consume.Add(SpiritItem(id, 1));
        }
        if (previous > 0)
        {
            game.Inventory.AddItem(previous, 1);
            give.Add(SpiritItem(previous, 1));
        }
        socket["orvId"] = previous == id ? 0 : id;
        return SaveSpiritPart(gear, index, part, progress, consume, give);
    }

    private JsonObject SaveSpiritPart(JsonObject gear, int index, string part, JsonObject progress, JsonArray consume, JsonArray give)
    {
        var all = gear["strengthPart"] ??= new JsonObject();
        all[part] = progress;
        var reply = new JsonObject
        {
            ["code"] = 200, ["index"] = index, ["part"] = part, ["strengthPart"] = all.DeepClone(),
            ["consume"] = consume, ["give"] = give
        };
        RefreshSpiritPower(reply, part, index);
        game.SaveEquipmentMutation();
        return reply;
    }
}
