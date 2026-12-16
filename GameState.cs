using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	private enum ResolveKind
	{
		Gem,
		HaloItem,
		SecretItem
	}

	private sealed record PetRelation(int Id, int Type, int SwitchId, int HetiId, int Roost, string Name, int ResourceId, int ResourceMale, int ResourceFemale);

	private sealed record PetSeed(int Id, string Name, int[] Skills, int Quality, int HpMax, int Atk, int PhyDef, int ReHp, int HpQualification, int ReHpQualification, int AtkQualification, int DefQualification, int TrainMax, int Grow);

	private sealed record PetEquipmentSeed(int Id, string Part, string Name, int HpMax, int Atk, int PhyDef, int Hit);

	internal readonly string featureConfigRoot;

	private readonly Dictionary<string, JsonObject> featureTables = new Dictionary<string, JsonObject>(StringComparer.Ordinal);

	private const int ForgeSchemaVersion = 2;

	private const int ClientRoleLevelFallback = 168;

	private const int MainBagMax = 500;

	private const int WarehouseBagMax = 250;

	private const int SuperWarehouseBagMax = 25;

	private const int FeatherBagMax = 24;

	private const int RuneBagMax = 96;

	private const int FormationFlagBagMax = 120;

	private const int PetElfBagMax = 20;

	private const int TitleBagMax = 100;

	private const int TitleSeedVersion = 1;

	private static readonly string[] BagCapacityKeys = new string[12]
	{
		"equipBagMax", "fashionBagMax", "itemBagMax", "consumablesBagMax", "featherBagMax", "itemWarehouseMax", "consumablesWarehouseMax", "superWareHouseItemBagMax", "superWareHouseConsumablesBagMax", "runeBagMax",
		"formationFlagBagMax", "petElfBagMax"
	};

	private static readonly string[] EquipmentAttributeNames = new string[22]
	{
		"hpMax", "mpMax", "atk", "phyDef", "magRes", "reduceMagDef", "hit", "dodge", "critical", "toughness",
		"lucky", "guardian", "reHP", "reMP", "lightResist", "darkResist", "waterResist", "fireResist", "woodResist", "soilResist",
		"windResist", "rayResist"
	};

	internal static readonly string[] PowerAttributeNames = new string[12]
	{
		"hpMax", "mpMax", "atk", "phyDef", "hit", "dodge", "critical", "toughness", "lucky", "guardian",
		"reHP", "reMP"
	};

	internal static readonly IReadOnlyDictionary<string, double> RolePowerWeightFallback = new Dictionary<string, double>(StringComparer.Ordinal)
	{
		["hpMax"] = 1.0,
		["mpMax"] = 2.0,
		["atk"] = 12.0,
		["phyDef"] = 40.0,
		["hit"] = 4.0,
		["dodge"] = 6.0,
		["critical"] = 6.0,
		["toughness"] = 4.0,
		["lucky"] = 6.0,
		["guardian"] = 4.0,
		["reHP"] = 180.0,
		["reMP"] = 360.0
	};

	internal static readonly int[][] RoleSkills = new int[8][]
	{
		new int[6] { 1101010, 1101020, 1101030, 1101040, 1301010, 1201010 },
		new int[6] { 1102010, 1102020, 1102030, 1102040, 1302010, 1202010 },
		new int[6] { 1103010, 1103020, 1103030, 1103040, 1303010, 1203010 },
		new int[6] { 1104010, 1104020, 1104030, 1104040, 1304010, 1204010 },
		new int[6] { 1105010, 1105020, 1105030, 1105040, 1305010, 1205010 },
		new int[6] { 1106010, 1106020, 1106030, 1106040, 1306010, 1206010 },
		new int[6] { 1107010, 1107020, 1107030, 1107040, 1307010, 1207010 },
		new int[6] { 1108010, 1108020, 1108030, 1108040, 1308010, 1208010 }
	};

	private static readonly PetSeed[] StarterPets = new PetSeed[8]
	{
		new PetSeed(170111101, "天马", new int[2] { 4100110, 4100210 }, 1, 1547, 43, 9, 3, 550, 530, 460, 480, 4, 1),
		new PetSeed(170921101, "青龙", new int[2] { 4108110, 4108210 }, 2, 2430, 83, 13, 4, 870, 720, 880, 720, 5, 1),
		new PetSeed(170211101, "玉兔", new int[2] { 4101110, 4101210 }, 1, 1434, 49, 8, 3, 510, 500, 530, 450, 4, 1),
		new PetSeed(170731301, "雪魄冰马", new int[3] { 4106130, 4106230, 4106320 }, 3, 3326, 99, 20, 6, 1190, 1100, 1060, 1080, 5, 3),
		new PetSeed(170131301, "玄天火马", new int[3] { 4100130, 4100230, 4100320 }, 3, 3403, 94, 20, 6, 1210, 1160, 1010, 1050, 5, 3),
		new PetSeed(170311101, "雪球", new int[2] { 4102110, 4102210 }, 1, 1477, 47, 9, 2, 530, 480, 510, 500, 4, 1),
		new PetSeed(170821101, "朱雀", new int[2] { 4107110, 4107210 }, 2, 2385, 80, 12, 4, 850, 850, 850, 620, 5, 1),
		new PetSeed(170111201, "烈焰天马", new int[3] { 4100120, 4100220, 4100310 }, 1, 1547, 43, 9, 3, 550, 530, 460, 480, 4, 2)
	};

	private static readonly PetEquipmentSeed[] StarterPetEquipment = new PetEquipmentSeed[4]
	{
		new PetEquipmentSeed(111101001, "armet", "噬火护盘", 0, 0, 0, 15),
		new PetEquipmentSeed(111102001, "armour", "噬火护甲", 423, 0, 0, 0),
		new PetEquipmentSeed(111103001, "glove", "噬火爪套", 0, 15, 0, 0),
		new PetEquipmentSeed(111104001, "caliga", "噬火蹄甲", 0, 0, 4, 0)
	};

	internal readonly string path;

	private readonly MallCatalog mallCatalog;

	private readonly ShopCatalog shopCatalog;

	private readonly FashionCatalog fashionCatalog;

	internal readonly DungeonCatalog dungeonCatalog;

	internal readonly DropCatalog dropCatalog;

	private readonly ExpCatalog expCatalog;

	private readonly PetTrainingCatalog petTrainingCatalog;

	private readonly EquipmentForgeCatalog equipmentForgeCatalog;

	private readonly WingCatalog wingCatalog;

	internal readonly FairyCatalog fairyCatalog;

	internal readonly PowerAttributeCatalog powerAttributeCatalog;

	private readonly TitleCatalog titleCatalog;

	private readonly IReadOnlyDictionary<int, PetSeed> petDefinitions;

	private readonly IReadOnlyList<PetSeed> petWarehouseSeeds;

	private readonly IReadOnlyDictionary<int, PetRelation> petRelations;

	internal readonly object stateGate = new object();

	internal JsonObject user;

	internal JsonObject info;

	internal JsonObject? activeCopy;

	private int activeRecordIndex;

	internal string pendingMagicWeaponEntityId = string.Empty;

	private JsonObject? pendingMagicWeapon;

	private string pendingRuneEntityId = string.Empty;

	private JsonObject? pendingRune;

	private int MaxRoleLevel
	{
		get
		{
			int num = ParsePositiveInt(equipmentForgeCatalog.GetCommon("levelMax", 168.ToString(CultureInfo.InvariantCulture)));
			return Math.Min(expCatalog.MaxLevel, (num > 0) ? num : 168);
		}
	}

	private JsonObject? FeatureRow(string table, int id)
	{
		if (!featureTables.TryGetValue(table, out JsonObject value))
		{
			value = JsonNode.Parse(ConfigFiles.ReadAllText(Path.Combine(featureConfigRoot, table + ".json"))).AsObject();
			featureTables[table] = value;
		}
		return value[id.ToString(CultureInfo.InvariantCulture)] as JsonObject;
	}

	internal JsonObject FeatureTable(string table)
	{
		if (!featureTables.TryGetValue(table, out JsonObject value))
		{
			value = JsonNode.Parse(ConfigFiles.ReadAllText(Path.Combine(featureConfigRoot, table + ".json"))).AsObject();
			featureTables[table] = value;
		}
		return value;
	}


	internal GameState(string path, string configRoot)
	{
		this.path = path;
		featureConfigRoot = configRoot;
		mallCatalog = new MallCatalog(Path.Combine(configRoot, "Mall.json"));
		shopCatalog = new ShopCatalog(Path.Combine(configRoot, "Shop.json"));
		fashionCatalog = new FashionCatalog(Path.Combine(configRoot, "Fashion.json"));
		dungeonCatalog = new DungeonCatalog(Path.Combine(configRoot, "Dungeon.json"));
		dropCatalog = new DropCatalog(Path.Combine(configRoot, "DropSvr.json"));
		expCatalog = new ExpCatalog(Path.Combine(configRoot, "EXP.json"));
		petTrainingCatalog = new PetTrainingCatalog(configRoot);
		equipmentForgeCatalog = new EquipmentForgeCatalog(configRoot);
		powerAttributeCatalog = new PowerAttributeCatalog(Path.Combine(configRoot, "PowerAttribute.json"));
		titleCatalog = new TitleCatalog(Path.Combine(configRoot, "Title.json"));
		wingCatalog = new WingCatalog(configRoot);
		fairyCatalog = new FairyCatalog(configRoot);
		(IReadOnlyDictionary<int, PetSeed>, IReadOnlyList<PetSeed>) tuple = LoadPetCatalog(configRoot);
		petDefinitions = tuple.Item1;
		petWarehouseSeeds = tuple.Item2;
		petRelations = LoadPetRelations(configRoot);
		try
		{
			JsonObject jsonObject = JsonNode.Parse(File.ReadAllText(path))?.AsObject();
			user = jsonObject?["user"]?.AsObject() ?? CreateUser();
			info = jsonObject?["info"]?.AsObject() ?? CreateInfo(user);
		}
		catch
		{
			user = CreateUser();
			info = CreateInfo(user);
		}
		NormalizeUserRecords();
		NormalizeInfo(user);
		NormalizeForgeEquipmentState();
		NormalizeFashionExp();
		RefreshEquippedFashionBaoZhu();
		EnsureDailyTaskSpecial();
		EnsureQuestState();
		if (ReadInt(user, "recordCount", 0) > 0) Save();
	}

}
