using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    // 旧档宠物奥义迁移与宝石注灵
    private void TestPetBonus()
    {
        if (!hasSave) PrepareRecord("petbonus");
        var read=Enter()["p1"]["equipments"]["pet"];
        Check((int)read["aoyiSkill"]["pet"]["4111410"]>=1,"legacy skill");
        var beast=game.info["p1"]["equipments"]["pet"].AsObject();
        var claw=beast["equipments"]["glove"].AsObject();
        Check(game.Power.EquipmentAttributes(claw)["atk"]==972,"gem and injection");
        int withGems=game.Power.PetScore(beast);
        var gems=claw["inlay"].DeepClone();
        claw["inlay"]=new JsonObject();
        Check(game.Power.PetScore(beast)<withGems,"gem power");
        claw["inlay"]=gems;
        beast["aoyiSkill"]["pet"]=new JsonObject();
        game.AddGiveToBag(new(){["type"]="item",["subType"]=101712014,["count"]=2});
        int stock=game.GetBagItemCount(101712014);
        var req=new JsonObject{["entityId"]=beast["entityId"].DeepClone(),["skillId"]=4111410};
        Call("scene.petHandler.studyAoyi",req);
        Call("scene.petHandler.studyAoyi",req,false);
        Check(game.GetBagItemCount(101712014)==stock-1,"cost");
        game=new GameState(path,cfg);
        Check((int)Enter()["p1"]["equipments"]["pet"]["aoyiSkill"]["pet"]["4111410"]==1,"reload");
        Console.WriteLine("Pet bonuses OK");
    }

    // 魂魄洗练、封魂与卸下
    private void TestSoul()
    {
        // 可独立运行，原有传入存档副本的用法也保留。
        if (!hasSave)
        {
            Call("connector.roleHandler.createRecord", new() { ["index"]=0, ["roleId1"]=2001 });
            Enter();
            string subject = Add(170211101, "pet");
            string helmet = Add(111101002);
            Call("scene.animalHandler.fightPet", new() { ["entityId"]=subject });
            Call("scene.petHandler.putOnEquip", new() { ["petEntityId"]=subject, ["entityId"]=helmet, ["type"]="equipment" });
        }
        var loaded=Enter();
        var pet=loaded["p1"]["equipments"]["pet"];
        var helm=pet["equipments"]["armet"];
        var gearId=helm["entityId"].ToString();
        int hit=(int)helm["hit"];
        foreach(var elf in loaded["bag"]["petElf"].AsObject())
            if((int)elf.Value["id"]==240200101) Check((int)elf.Value["level"]<=5,"old dragon");
        string Add(int id,string type="equipment",int count=1){
            var reward=new JsonObject{["type"]=type,["subType"]=id,["count"]=count};
            game.AddGiveToBag(reward);
            return reward["entityId"]?.ToString();
        }
        string dragon=Add(240200101,"petElf");
        Check((int)game.info["bag"]["petElf"][dragon]["level"]==0,"dragon grant");
        var key=Add(111191001);
        Add(101005201,"item",20);
        Add(101006151,"item",8);
        game.SetMoney("spirit",5000000);
        JsonObject Act(string op,string target="",bool ok=true,string source="")=>Call("scene.petHandler.soul",
            new(){["action"]=op,["target"]=target,["soul"]=key,["source"]=source},ok);
        Act("list");
        Act("up");
        Check((int)game.info["bag"]["equip"][key]["level"]==1,"up");
        Act("wash");
        Act("accept");
        var from=key;
        key=Add(111191001);
        Act("inherit",source:from);
        Check(game.info["bag"]["equip"][from]==null,"inherit");
        int initialPower = (int)pet["fightPower"];
        var sealedItem=Act("seal",gearId);
        Check((int)sealedItem["equip"]["hit"]>hit && game.info["bag"]["equip"][key]==null,"seal");
        Act("seal",gearId,false);
        var listing=Act("list");
        JsonNode Row(JsonObject response)=>response["rows"].AsArray().Single(x=>x["key"].ToString()==key);
        Check((int)sealedItem["pet"]["fightPower"]==initialPower+(int)Row(listing)["power"],"soul counted once");
        Check((bool)Row(listing)["worn"] && (int)Row(listing)["washNeed"]==8 && (int)Row(listing)["need"]==20,"worn list");
        Check(listing["pets"].AsArray().Any(x=>x["slots"].AsArray().Any(k=>k.ToString()==key)),"owner");
        Add(101005201,"item",40);
        game.StoreSpirit(3000000);
        var enhanced=Act("all");
        Check(game.GetMoney("spirit")==114496,"soul spend");
        Check((int)Row(enhanced)["level"]==3 && (int)enhanced["equip"]["hit"]==(int)sealedItem["equip"]["hit"]+296,"worn upgrade");
        Add(101026009,"item",3);
        Act("single",ok:false,source:"bad");
        var rolled=Act("single",source:"hit");
        Check(Row(rolled)["item"]["pendingResetAttr"].AsObject().Count==1,"single");
        Act("keep");
        Act("advanced");
        var accepted=Act("accept");
        Check((int)accepted["equip"]["hit"]==hit+(int)Row(accepted)["item"]["hit"]+444,"wash delta");
        Act("inherit",ok:false,source:key);
        var other=Add(111193001);
        var oldKey=key;
        key=other;
        Act("seal",gearId,false);
        key=oldKey;
        Check((int)Row(Act("list"))["level"]==3,"invalid seal kept soul");
        game=new GameState(path,cfg);
        Enter();
        var removed=Act("remove",gearId);
        Check((int)removed["equip"]["hit"]==hit && (int)removed["returned"]["level"]==3,"remove");
        Check((int)removed["pet"]["fightPower"]==initialPower,"unseal restores score");
        var activePet=game.info["p1"]["equipments"]["pet"].AsObject();
        var activeGear=activePet["equipments"]["armet"].AsObject();
        activeGear["injectLevel"]=0;
        activeGear["inlay"]=new JsonObject{["0"]=101201001};
        double beforeHp=game.Power.EquipmentAttributes(activeGear)["hpMax"];
        Add(101006202,"item",1);
        Call("scene.equipHandler.inject",new(){["entityId"]=gearId});
        Check(game.Power.EquipmentAttributes(activeGear)["hpMax"]==beforeHp+430 &&
              (int)activePet["fightPower"]==game.Power.PetScore(activePet),"active pet life gem injection");
        Console.WriteLine("Soul OK");
    }
}
