using System.Text.Json;
using System.Text.Json.Nodes;

/// <summary>每组独立运行，配置来自客户端的同级目录。临时存档只在本次测试进程内使用。</summary>
internal sealed partial class StageChecks
{
    private sealed record Case(string Name, string Description, Action<StageChecks> Run,
        bool Quick = false, bool AcceptsSave = false);

    // 一键脚本通过 --list 读取清单。新用例只在此处注册，避免两份列表发生偏差。
    private static readonly Case[] Cases =
    [
        new("services", "公共服务、切档与写入失败回滚", c => c.TestServices(), Quick: true),
        new("editor", "存档编辑、洗练范围、备份与重登战力", c => c.TestEditor(), Quick: true, AcceptsSave: true),
        new("routing", "入档、共享路由与关闭入口", c => c.TestRouting(), Quick: true),
        new("modules", "52 条模块响应与兑换", c => c.TestModules(), Quick: true),
        new("power", "八职业、双角色与宠物战力", c => c.TestPower(), Quick: true),
        new("levels", "170 级、旧档经验、技能门槛与宠物经验", c => c.TestLevels(), Quick: true),
        new("stage", "主线、隐藏关、日常、精英与噩梦", c => c.TestStage(), Quick: true, AcceptsSave: true),
        new("fls", "福禄寿挑战、点券、速通和祝福掉落", c => c.TestFls(), Quick: true),
        new("mall", "商城上下架、限购和发货", c => c.TestMall(), Quick: true),
        new("bag", "背包、宠物养成与装备", c => c.TestBag(), Quick: true),
        new("warehouse", "仓库材料与消耗品存取、重试和重登", c => c.TestWarehouse(), Quick: true),
        new("forge", "玄铸台、灵装背包和灵玉", c => c.TestSpiritGear(), Quick: true),
        new("trial", "神兽森林、丹熏山与灵宠试炼", c => c.TestTrial(), AcceptsSave: true),
        new("secret", "技能秘籍", c => c.TestSecret(), AcceptsSave: true),
        new("titles", "称号激活、升级与穿戴", c => c.TestTitles()),
        new("spirit", "器灵进阶", c => c.TestSpirit()),
        new("wing", "翅膀、羽毛与时装套装", c => c.TestWing()),
        new("formation", "阵旗、阵眼与洗练", c => c.TestFormation()),
        new("relic", "法宝洗练、免费重置与圣光祈愿", c => c.TestRelic(), Quick: true),
        new("tower", "镇妖塔关闭与灵符交易、镶嵌", c => c.TestTower(), AcceptsSave: true),
        new("halo", "光环激活、培养与皮肤", c => c.TestHalo(), AcceptsSave: true),
        new("fairy", "幻兽培养、光环与喂养", c => c.TestFairy()),
        new("soul", "魂魄洗练、封魂与卸下", c => c.TestSoul(), AcceptsSave: true),
        new("petbonus", "旧档宠物奥义迁移与宝石注灵", c => c.TestPetBonus(), AcceptsSave: true),
        new("forget", "去灵花与潜能遗忘", c => c.TestForget(), AcceptsSave: true),
        new("audit", "入档面板与重复登录", c => c.TestAudit(), AcceptsSave: true),
        new("sessions", "副本归属、重复结算与切档清理", c => c.TestSessions(), Quick: true),
    ];

    private readonly DirectoryInfo dir;
    private readonly string path;
    private readonly string cfg;
    private readonly bool hasSave;
    private GameState game;

    private StageChecks(DirectoryInfo directory, string config, string source)
    {
        dir = directory;
        path = Path.Combine(dir.FullName, "savegame.json");
        cfg = config;
        hasSave = source != null;
        if (hasSave) SaveFixture.Copy(source, path);
        game = new GameState(path, cfg);
    }

    private static int Main(string[] args)
    {
        Console.OutputEncoding = System.Text.Encoding.UTF8;
        try
        {
            if (args is ["--list"])
            {
                Console.WriteLine(JsonSerializer.Serialize(Cases.Select(c => new { c.Name, c.Description, c.Quick, c.AcceptsSave })));
                return 0;
            }
            string name = "stage", source = null;
            string config = Path.GetFullPath(Path.Combine(AppContext.BaseDirectory, "..", "config"));
            bool named = false;
            for (int i = 0; i < args.Length; i++)
            {
                if (args[i] == "--config" && i+1 < args.Length) config = Path.GetFullPath(args[++i]);
                else if (args[i].StartsWith("--") && !named) { name = args[i][2..]; named = true; }
                else if (!args[i].StartsWith("-") && source == null) source = Path.GetFullPath(args[i]);
                else throw new ArgumentException("参数无效，每次仅运行一组。用 --list 查看清单。");
            }
            var test = Cases.SingleOrDefault(c => c.Name == name)
                ?? throw new ArgumentException($"未知测试组 {name}，用 --list 查看清单。");
            if (source != null && !test.AcceptsSave)
                throw new ArgumentException($"测试组 {name} 只使用新角色。");
            if (!Directory.Exists(config)) throw new DirectoryNotFoundException(config);

            var temp = Directory.CreateTempSubdirectory("zm5-stage-");
            try
            {
                test.Run(new StageChecks(temp, config, source));
                Console.WriteLine($"PASS [{test.Name}] {test.Description}");
            }
            finally { temp.Delete(recursive: true); }
            return 0;
        }
        catch (Exception error)
        {
            Console.Error.WriteLine(error);
            return 1;
        }
    }

    private static void Check(bool ok, string text)
    {
        if (!ok) throw new InvalidOperationException(text);
    }

    // 预期拒绝的请求也必须走业务校验，不能把异常回滚误判为正常拒绝。
    private JsonObject Call(string route, JsonObject data = null, bool success = true)
    {
        var reply = game.Handle(route.Contains('.') ? route : "scene.copyHandler." + route, data ?? new());
        Check(reply["error"]?.ToString()?.StartsWith("请求失败，未完成本次操作") != true, route + " 发生意外回滚");
        Check(((int)reply["code"] == 200) == success, route + " " + reply["code"] + " " + reply["error"] + reply["msg"]);
        return reply;
    }
    private JsonObject Enter() => Call("connector.entryHandler.entry",new(){["index"]=0})["info"].AsObject();
    private JsonObject Start(int mid) => Call("createSinglePlayerCopy",new(){["mid"]=mid,["rnd"]=123});
    private JsonObject Finish(int bits=7) => Call("finishSingleCopy",new(){["win"]=bits>0,["starInfo"]=bits,["star"]=System.Numerics.BitOperations.PopCount((uint)bits),["rnd"]=0});
    private JsonObject Commit(int id, bool ok=true) => Call("scene.questHandler.commitQuest",new(){["qId"]=id},ok);
    private int Status(int id) => (int?)game.info["task"]["quest"].AsArray().FirstOrDefault(q=>(int)q["id"]==id)?["status"] ?? -1;

    // 不固定随机结果，核对候选范围、背包增量和重复领取限制。
    private void Draw()
    {
        var items=Call("getCard")["items"].AsArray().Select(i=>(int)i).ToArray();
        Check(items.Length>0,"no card preview");
        var before=items.Distinct().ToDictionary(x=>x,game.GetBagItemCount);
        var reward=Call("turnCard");
        int item=int.Parse(reward["give"][0]["subType"].ToString());
        Check(before.ContainsKey(item) && game.GetBagItemCount(item)==before[item]+1,"draw not delivered");
        Call("turnCard",null,false);
    }
}
