using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    private void TestEntranceEffects()
    {
        const string part = "wardRobeEntranceEffect";
        const string activate = "scene.equipHandler.activeWardRobe";
        const string wear = "scene.characterHandler.putOnEquip";
        const string remove = "scene.characterHandler.takeOffEquip";
        JsonObject Request(int id) => new() { ["index"]=0, ["type"]="wardrobe", ["part"]=part, ["id"]=id, ["entityId"]=id };
        int stones = game.Inventory.Count(101026005);
        foreach (int rank in new[] { 300001001,300001002,300001003,300002001,300002002,300002003 })
        {
            Call(activate, Request(rank), false);
            Call(wear, Request(rank), false);
        }
        foreach (var (id,material) in new[] { (300003001,101057001), (300004001,101057002) })
        {
            Call(activate, Request(id), false);
            Call(wear, Request(id), false);
            game.Inventory.AddItem(material, 2);
            var invalid = Request(id);
            invalid["part"] = "wardRobeArmor";
            Call(activate, invalid, false);
            var result = Call(activate, Request(id));
            Check((bool)result["wardRobe"][id.ToString()] && (int)result["consume"][0]["subType"]==material &&
                (int)result["consume"][0]["count"]==1,"登场特效扣料回包");
            Call(activate, Request(id), false);
            Check(game.Inventory.Count(material)==1 && game.Inventory.Count(101026005)==stones,"重复扣料或误扣幻化石");
            Call(wear, Request(id));
            game = new GameState(path,cfg);
            var entry = Enter();
            Check((int)entry["p1"]["equipments"][part]==id && (bool)entry["wardRobe"][id.ToString()],"登场特效重登");
        }
        Call(remove, Request(300003001), false);
        Call(remove, new() { ["type"]="wardrobe", ["part"]=part, ["index"]=0 });
        game = new GameState(path,cfg);
        Check((int)Enter()["p1"]["equipments"][part]==-1,"登场特效卸下");
    }
}
