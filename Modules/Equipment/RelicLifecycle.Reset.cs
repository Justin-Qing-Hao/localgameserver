using System;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal static partial class RelicLifecycle
{
    internal enum ResetMode { Stone, Materials, Vip, Prayer }

    private static string RollBlessings(JsonObject rule, string[] pool)
    {
        // 先按品质抽祝福数量，再从法宝允许的五行中等概率、不重复地抽取。
        int roll = Random.Shared.Next(100);
        for (int count = 1; count <= Math.Min(N(rule["num"]), pool.Length); count++)
        {
            roll -= N(rule["elements" + count]);
            if (roll >= 0) continue;
            Random.Shared.Shuffle(pool);
            return string.Join(",", pool.Take(count).Order());
        }
        throw new InvalidDataException("法宝祝福概率配置不完整");
    }

    private static string SelectedBlessings(JsonObject request, string allowed)
    {
        if (request["fiveList"] is not JsonArray { Count: 4 } list) return null;
        var pool = allowed.Split(',');
        var selected = list.Select(S).Distinct().Order().ToArray();
        return selected.Length == 4 && selected.All(pool.Contains) ? string.Join(",", selected) : null;
    }

    // 切换祈愿标签时客户端就请求预览，满成长或余额不足也要能看到结果。
    private static string PreviewPrayer(JsonObject request, JsonObject next, JsonObject row,
        JsonObject common, JsonObject wishes, int attr, out int price)
    {
        price = 0;
        if (N(row["isMagSR"]) != 1) return "该法宝尚未开启圣光祈愿";
        if (attr == 1)
        {
            int[] range = Range(row["growthRate"]);
            next["growthRate"] = WashLimits.Get(next, "growthRate", range[0], range[1]).Max;
            // 界面按该阶的原始成长区间报价，存档自定义范围只影响结果。
            price = (int)Math.Ceiling((range[1] - range[0] + 1) * D(common["consumeMagSRValue1"]));
        }
        else
        {
            var selected = SelectedBlessings(request, S(row["fiveElements"]));
            double chance = D(wishes["elements4"]) / 100;
            if (selected == null || N(wishes["num"]) < 4 || chance <= 0)
                return "请选择四种不同祝福";
            next["fiveElements"] = selected;
            price = (int)Math.Ceiling(1 / chance * D(common["consumeMagSRValue2"]));
        }
        return price > 0 ? null : "圣光祈愿消耗配置无效";
    }

    internal static JsonObject TryReset(GameState s, JsonObject request, ResetMode mode)
    {
        if (!Active(s)) return Error("请先进入存档");
        string entity = S(request["entityId"]);
        if (entity == "" || s.Equipment.FindMagicWeapon(entity) is not JsonObject item)
            return Error("请选择要洗练的法宝");
        int id = N(item["id"]);
        var row = Row(s, id);
        if (row == null || s.ClientTable("MagicweaponEments")[S(row["quality"])] is not JsonObject wishes ||
            s.ClientTable("Common")["1"] is not JsonObject common)
            return Error("法宝洗练配置缺失");

        bool prayer = mode == ResetMode.Prayer;
        bool immediate = mode is ResetMode.Materials or ResetMode.Vip;
        int attr = immediate ? 3 : N(request["attr"]);
        if (attr is < 1 or > 3 || prayer && attr == 3) return Error("法宝洗练类型无效");
        var next = item.DeepClone().AsObject();
        var consume = new JsonArray();
        int price = 0;
        if (prayer)
        {
            if (PreviewPrayer(request, next, row, common, wishes, attr, out price) is string reason)
                return Error(reason);
        }
        else
        {
            int[] range = Range(row["growthRate"]);
            var limits = WashLimits.Get(item, "growthRate", range[0], range[1]);
            if (mode == ResetMode.Stone)
            {
                string key = attr switch { 1 => "growthRateReset", 2 => "fiveElementsReset", _ => "amuletReset" };
                int stone = N(common[key]);
                int gain = N(common["getMagSRValue" + attr]);
                if (stone <= 0 || gain <= 0) return Error("法宝洗练石配置缺失");
                if (request.ContainsKey("itemId") && N(request["itemId"]) != stone)
                    return Error("洗练石与所选属性不匹配");
                if (attr == 1 && N(item["growthRate"]) >= limits.Max) return Error("法宝成长值已满");
                consume.Add(new JsonObject { ["type"]="item", ["subType"]=stone, ["count"]=1 });
                next["srValue"] = checked(N(item["srValue"]) + gain);
            }
            else if (mode == ResetMode.Materials)
            {
                if (s.ClientTable("MagicweaponReset")[S(item["id"])] is not JsonObject materials)
                    return Error("法宝重置材料配置缺失");
                consume = Costs(materials, ticket: false);
            }
            else
            {
                var vip = s.FeatureRow("VIP", N(s.info["vip"]?["level"]));
                var daily = s.Equipment.WashDay();
                int used = N(daily["amuletResetCnt"]);
                if (used >= N(vip?["amuletResetNum"])) return Error("今日法宝免费重置次数已用完");
                daily["amuletResetCnt"] = used + 1;
            }
            if (Enough(s, consume) is string error) return Error(error);
            if (attr != 2) next["growthRate"] = Random.Shared.Next(limits.Min, limits.Max + 1);
            if (attr != 1) next["fiveElements"] = RollBlessings(wishes, S(row["fiveElements"]).Split(','));
            Consume(s, consume);
            // 洗练石在出结果时消耗，重洗或放弃替换也保留本次圣光值。
            item["srValue"] = N(next["srValue"]);
        }
        Stats(next, row);
        var result = new JsonObject
        {
            ["code"]=200, ["type"]=attr == 3 ? 0 : 1, ["consume"]=consume,
            ["newMagicWeapon"]=next, ["magicWeapon"]=next.DeepClone()
        };
        if (mode == ResetMode.Vip) result["everyDaySetting"] = s.Equipment.WashDay().DeepClone();
        if (immediate)
        {
            ApplyReset(s, item, next, attr, result);
        }
        else
        {
            s.pendingMagicWeaponEntityId = entity;
            s.pendingMagicWeapon = new JsonObject
            {
                ["id"]=id, ["attr"]=attr, ["price"]=price,
                ["growthRate"]=N(next["growthRate"]), ["fiveElements"]=S(next["fiveElements"])
            };
            if (!prayer) SaveReset(s);
        }
        return result;
    }

    internal static JsonObject ConfirmReset(GameState s, JsonObject request, bool prayer)
    {
        var pending = s.pendingMagicWeapon;
        string entity = s.pendingMagicWeaponEntityId;
        if (!Active(s) || pending == null || string.IsNullOrEmpty(entity) ||
            (request.ContainsKey("entityId") && S(request["entityId"]) != entity) ||
            s.Equipment.FindMagicWeapon(entity) is not JsonObject item || N(item["id"]) != N(pending["id"]) ||
            prayer != (N(pending["price"]) > 0))
            return Error("没有对应的待确认洗练结果");

        int attr = N(pending["attr"]);
        if (prayer && (N(request["attr"]) != attr ||
            attr == 2 && SelectedBlessings(request, S(pending["fiveElements"])) == null))
            return Error("祈愿选择已变化，请重新预览");
        if (request.ContainsKey("confirm") && S(request["confirm"]) is not ("0" or "1"))
            return Error("洗练确认参数无效");
        var result = new JsonObject { ["code"]=200 };
        if (S(request["confirm"]) == "0")
        {
            ClearReset(s);
        }
        else
        {
            if (prayer)
            {
                if (attr == 1 && N(item["growthRate"]) >= N(pending["growthRate"])) return Error("法宝成长值已满");
                if (attr == 2 && string.Join(",", S(item["fiveElements"]).Split(',').Order()) == S(pending["fiveElements"]))
                    return Error("请重新选择法宝祝福类型");
                int price = N(pending["price"]);
                if (N(item["srValue"]) < price) return Error("圣光值不足");
                item["srValue"] = N(item["srValue"]) - price;
            }
            ApplyReset(s, item, pending, attr, result);
        }
        result["magicWeapon"] = item.DeepClone();
        return result;
    }

    private static void ApplyReset(GameState s, JsonObject item, JsonObject next, int attr, JsonObject result)
    {
        // 预览后可能升级、换装或镶嵌，只写回洗练的属性。
        if (attr != 2) item["growthRate"] = N(next["growthRate"]);
        if (attr != 1) item["fiveElements"] = S(next["fiveElements"]);
        Refresh(s, item);
        ClearReset(s);
        s.Power.Refresh().Attach(result, N(item["index"]) + 1);
        SaveReset(s);
    }

    private static void ClearReset(GameState s)
    {
        s.pendingMagicWeaponEntityId = string.Empty;
        s.pendingMagicWeapon = null;
    }

    private static void SaveReset(GameState s)
    {
        s.SaveActiveRoleLoadout(s.info["p1"].AsObject());
        s.Save();
    }
}
