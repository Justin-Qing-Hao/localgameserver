using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.Json;
using System.Text.Json.Nodes;
using static GameState;

/// <summary>目录和写操作由同一份服务端白名单生成。浏览器不能传入任意存档路径或属性名。</summary>
internal sealed partial class EditorSheet(GameState game)
{
    private sealed record Field(string key, string name, long value, long low, long high,
        long min, long max, int? floor, int? cap, int bonus);
    private sealed class Group(string category, string name, string location, JsonObject owner)
    {
        public string category { get; } = category;
        public string name { get; } = name;
        public string location { get; } = location;
        public string entity { get; } = owner?["entityId"]?.ToString();
        public string id { get; } = owner?["id"]?.ToString();
        public List<Field> fields { get; } = new();
        internal readonly Dictionary<string, Action<long>> writers = new();
        internal Action finish;

        internal void Basic(string key, string label, long value, long low, long high, Action<long> set)
        {
            fields.Add(new(key,label,value,low,high,low,high,null,null,0));
            writers.Add(key,set);
        }

        internal void Stat(string key, int low, int high, int floor = 0, int bonus = 0,
            Action<int> write = null, int? value = null)
        {
            var bounds = WashLimits.Get(owner,key,low,high);
            fields.Add(new(key,Label(key),value ?? ReadInt(owner,key,0)-bonus,low,high,bounds.Min,bounds.Max,
                floor,WashLimits.Ceiling(key),bonus));
            writers.Add(key,n => {
                if (write != null) write((int)n);
                else owner[key] = checked((int)n+bonus);
            });
        }

        internal void Apply(JsonObject changes, bool expanded)
        {
            foreach (var (key,node) in changes.OrderBy(p=>p.Key=="level"?0:1))
            {
                var f = fields.Find(x => x.key == key);
                if (f == null || node is not JsonObject edit || edit.Count == 0 ||
                    edit.Any(p => p.Key is not ("value" or "min" or "max")))
                    throw new ArgumentException("未知的编辑项，请重新读取。");
                long Number(string k, long fallback)
                {
                    if (!edit.ContainsKey(k)) return fallback;
                    if (edit[k] is JsonValue v)
                    {
                        if (v.TryGetValue<long>(out long n)) return n;
                        if (v.TryGetValue<int>(out int i)) return i;
                    }
                    throw new ArgumentException(name + " · " + f.name + " 需要整数");
                }
                long lo=Number("min",f.min), hi=Number("max",f.max);
                if (edit.ContainsKey("min") || edit.ContainsKey("max"))
                {
                    if (!expanded || f.floor == null || lo < f.floor || hi > f.cap || lo > hi)
                        throw new ArgumentException($"{name} · {f.name} 扩展范围无效，允许 {f.floor} 到 {f.cap}");
                    new WashLimits((int)lo,(int)hi).Store(owner,key,lo==f.low && hi==f.high);
                }
                // 灵符只允许改总范围，两个分量在整组写完后一起校验。
                if (key=="total")
                {
                    if (edit.ContainsKey("value")) throw new ArgumentException("请直接分配灵符词条");
                    continue;
                }
                long value=Number("value",f.value);
                if (value < lo || value > hi)
                    throw new ArgumentException($"{name} · {f.name} 应在 {lo} 到 {hi} 之间");
                writers[key](value);
            }
            finish?.Invoke();
        }
    }

    private readonly List<Group> groups = new();
    private readonly List<(string name,JsonObject pet)> pets = new();
    private readonly List<Action> finalize = new();
    private static string Label(string k) => k switch {
        "hpMax"=>"生命","mpMax"=>"魔法","atk"=>"攻击","phyDef"=>"防御","hit"=>"命中","dodge"=>"闪避",
        "critical"=>"暴击","toughness"=>"韧性","lucky"=>"幸运","guardian"=>"守护","reHP"=>"回血","reMP"=>"回魔",
        "hpQualification"=>"生命资质","atkQualification"=>"攻击资质","reHpQualification"=>"回血资质",
        "defQualification"=>"防御资质","physical"=>"体质","bone"=>"根骨","capacity"=>"潜力",
        "growthRate"=>"成长率","total"=>"词条总和",_=>k };

    private Group Add(string category,string name,string location,JsonObject owner=null)
    {
        var group=new Group(category,name,location,owner);
        groups.Add(group);
        return group;
    }

    private static IEnumerable<JsonObject> Items(JsonNode node) =>
        node is JsonObject map ? map.Select(p=>p.Value).OfType<JsonObject>() : Enumerable.Empty<JsonObject>();

    private void Basics()
    {
        var wallet=Add("基础","账户钱包","所有存档共享");
        wallet.Basic("spirit","灵魂",game.Wallet.Spirit,0,CurrencyService.MaxSpirit,game.Wallet.SetSpirit);
        var local=Add("基础","存档资源","仅当前存档");
        void Money(Group group,string key,string label) =>
            group.Basic(key,label,game.Wallet.Get(key),0,1000000000,n=>game.Wallet.Set(key,(int)n));
        Money(wallet,"ticket","点券");
        Money(wallet,"yuanbao","元宝");
        Money(wallet,"baoquan","宝券");
        Money(wallet,"haloMoney","光玉");
        Money(local,"fairyMoney","仙魄");
        Money(local,"trialStone","妖灵豆");
        Money(local,"lingyu","妖灵玉");
        Money(local,"gutou","骨头");
        local.Basic("sweepEnergy","速通能量",ReadInt(game.info,"sweepEnergy",0),0,1000000,n=>game.info["sweepEnergy"]=(int)n);
        foreach(string slot in new[]{"p1","p2"})
        {
            if(game.info[slot] is not JsonObject role || ReadInt(role,"charId",0)<=0) continue;
            string who=slot.ToUpperInvariant();
            var g=Add("基础",who+" · "+ReadString(role,"name","角色"),"角色基础值",role);
            g.Basic("level","等级",ReadInt(role,"level",1),1,game.MaxRoleLevel,n=>{
                // 满级旧档可能留有数亿经验，降级时不能用原余额立刻升回去。
                role["level"]=(int)n;
                role["exp"]=0;
            });
            g.Basic("exp","本级经验",ReadInt(role,"exp",0),0,int.MaxValue,n=>role["exp"]=(int)n);
            foreach(string key in CombatPowerService.RoleKeys)
                g.Basic(key,Label(key),ReadInt(role,key,0),key=="hpMax"?1:0,1000000,n=>{
                    role[key]=(int)n;
                    if(key=="hpMax") role["hp"]=(int)n;
                    if(key=="mpMax") role["mp"]=(int)n;
                });
            g.finish=()=>game.NormalizeRoleExperience(role);
            var gear=role["equipments"] as JsonObject;
            foreach(var item in Items(gear))
                if(item["type"]?.ToString()=="equipment") Equipment(item,who+" · 穿戴");
            if(gear?["amulet"] is JsonObject relic) Relic(relic,who);
            if(gear?["wing"] is JsonObject wing) Wing(wing,who);
            if(gear?["pet"] is JsonObject pet) Pet(pet,who+" · 出战");
        }
    }

    internal JsonArray Build()
    {
        Basics();
        foreach(var flag in Items(game.info["formation"])) Flag(flag,"已装配");
        var bag=game.info["bag"] as JsonObject;
        foreach(var item in Items(bag?["equip"])) Equipment(item,"背包");
        foreach(var item in Items(bag?["pet"])) Pet(item,"休息");
        foreach(var item in Items(bag?["magicWeapon"])) Relic(item,"背包");
        foreach(var item in Items(bag?["rune"])) Rune(item,"背包");
        foreach(var item in Items(bag?["formationFlag"])) Flag(item,"背包");
        foreach(var item in Items(bag?["wing"])) Wing(item,"背包");
        foreach(var item in Items(bag?["feather"])) Feather(item,"背包",null);
        foreach(var item in Items(bag?["item"]))
        {
            int id=ReadInt(item,"id",0);
            if(id<=0 || ReadInt(item,"count",0)<=0) continue;
            var g=Add("道具",ReadString(game.FeatureRow("Prop",id),"name",id.ToString()),"背包",item);
            g.Basic("count","堆叠数量",ReadInt(item,"count",0),1,1000000,n=>item["count"]=(int)n);
        }
        groups.RemoveAll(g=>g.fields.Count==0);
        return JsonSerializer.SerializeToNode(groups).AsArray();
    }

    internal void Apply(JsonObject changes,bool expanded)
    {
        if(changes==null || changes.Count==0) throw new ArgumentException("请先修改数值");
        // 始终按目录顺序结算，先改装备裸值，再加封魂差额，不受网页操作顺序影响。
        foreach(var (id,node) in changes)
            if(!int.TryParse(id,out int i) || i<0 || i>=groups.Count || id!=i.ToString() || node is not JsonObject { Count:>0 })
                throw new ArgumentException("物品已变动，请重新读取");
        for(int i=0;i<groups.Count;i++)
            if(changes[i.ToString()] is JsonObject edit) groups[i].Apply(edit,expanded);
        foreach(var action in finalize) action();
    }

    internal JsonObject Scores()
    {
        var scores=game.Power.Refresh();
        var result=new JsonObject { ["P1"]=scores.P1 };
        if(scores.P2>0) result["P2"]=scores.P2;
        foreach(var (name,pet) in pets)
        {
            game.Power.RefreshPet(pet);
            result[name]=ReadInt(pet,"fightPower",0);
        }
        return result;
    }
}
