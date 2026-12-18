using System;
using System.Globalization;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
    private JsonObject ChangeSecretSkill(JsonObject request, bool upgrade)
    {
        int index = ReadInt(request,"index",0);
        string id = ReadInt(request,"secretId",0).ToString();
        if (index is <0 or >1 || info["p"+(index+1)] is not JsonObject role ||
            ClientTable("SecretSkill")[id] is not JsonObject cfg)
            return Error(400,"请选择角色和秘籍");
        string skill = cfg["bindSkillId"].ToString();
        if (ReadInt(role["skill"] as JsonObject,skill,0)<=0)
            return Error(400,"请先学习对应技能");
        var book = role["secretSkill"]?[skill]?[id] as JsonObject;
        int level = ReadInt(book,"level",0);
        var consume = new JsonArray();
        if (upgrade)
        {
            if (level>=ReadInt(cfg,"levelMax",0)) return Error(400,"秘籍已满级");
            string costId = cfg["consumeId"].ToString().Split(';')[level];
            if (ClientTable("ConsumeConfig")[costId] is not JsonObject cost ||
                !CanConsumeConfigured(cost,',',out _)) return Error(400,"秘籍材料不足");
            var next = new JsonObject { ["id"]=id, ["level"]=level+1, ["equip"]=ReadInt(book,"equip",0) };
            foreach (string suffix in new[]{"","2","3"})
            {
                string key = cfg["attributeT"+suffix].ToString();
                string value = cfg["attributeV"+suffix].ToString().Split(';')[level+1];
                next[key] = double.Parse(value,CultureInfo.InvariantCulture);
            }
            consume = ConsumeConfigured(cost,',');
            EnsureObjectOn(role,"secretSkill");
            EnsureObjectOn(role["secretSkill"].AsObject(),skill);
            role["secretSkill"][skill][id]=next;
        }
        else
        {
            int equip = ReadInt(request,"type",-1);
            if (level<=0 || equip is <0 or >1) return Error(400,"请先激活秘籍");
            if (equip==1 && ReadInt(book,"equip",0)==0 &&
                role["secretSkill"][skill].AsObject().Count(x=>ReadInt(x.Value as JsonObject,"equip",0)==1)>=3)
                return Error(400,"每个技能最多装备三个秘籍");
            book["equip"]=equip;
        }
        var score = GiftHandlerContract.Power(this);
        Save();
        return new JsonObject { ["code"]=200, ["consume"]=consume, ["secretSkill"]=role["secretSkill"].DeepClone(),
            ["power"]=score["power"].DeepClone(), ["fightPower"]=score["p"+(index+1)].DeepClone() };
    }
}
