using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    // 即使客户端还留有上一场的掉落编号，服务端也只能对当前角色的当前会话结算一次。
    private void TestSessions()
    {
        for (int slot = 0; slot < 2; slot++)
            Call("connector.roleHandler.createRecord", new() { ["index"]=slot, ["roleId1"]=2001+slot });
        Enter();
        if (Status(1)==1) { Start(1001); Finish(1); }
        if (Status(1)==2) Commit(1);
        Start(1);
        Check(StageSessionGuard.Matches(game), "副本应绑定当前角色");
        var first = game.activeCopy.DeepClone().AsObject();
        string firstRole = game.info["p1"]["charId"].ToString();
        game.pendingRune = new JsonObject { ["id"]=210010001 };
        game.pendingMagicWeapon = new JsonObject { ["id"]=130010001 };
        Call("connector.entryHandler.entry", new() { ["index"]=1 });
        Check(game.info["p1"]["charId"].ToString()!=firstRole && game.activeCopy==null &&
            game.pendingRune==null && game.pendingMagicWeapon==null, "切档应清理副本和待确认洗练");

        // 模拟旧版本遗留会话，验证校验发生在发放、任务更新之前。
        game.activeCopy = first;
        var before = game.info["bag"].DeepClone();
        Check(!StageSessionGuard.Matches(game), "旧会话不能归属于新角色");
        Call("syncDropInfo", new() { ["index"]=0 }, false);
        Call("finishSingleCopy", new() { ["win"]=true, ["star"]=3, ["rnd"]=0 }, false);
        Check(JsonNode.DeepEquals(before, game.info["bag"]), "旧会话发放了掉落");

        Enter();
        Start(1);
        Finish();
        var settled = game.info["bag"].DeepClone();
        long spirit = game.Wallet.Spirit;
        Call("finishSingleCopy", new() { ["win"]=true, ["star"]=3, ["rnd"]=0 }, false);
        Check(game.activeCopy==null && JsonNode.DeepEquals(settled, game.info["bag"]) &&
            spirit==game.Wallet.Spirit, "重复结算改变了库存或灵魂");
    }
}
