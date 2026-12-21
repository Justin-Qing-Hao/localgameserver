using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	internal enum ResolveKind
	{
		Gem,
		HaloItem,
		SecretItem
	}

	internal sealed record PetRelation(int Id, int Type, int SwitchId, int HetiId, int Roost, string Name, int ResourceId, int ResourceMale, int ResourceFemale);

	internal sealed record PetSeed(int Id, string Name, int[] Skills, int Quality, int HpMax, int Atk, int PhyDef, int ReHp, int HpQualification, int ReHpQualification, int AtkQualification, int DefQualification, int TrainMax, int Grow);


	internal ShopModule Shop { get; }
	internal CharacterModule Character { get; }
	internal EquipmentModule Equipment { get; }
	internal StageModule Stages { get; }
	internal PetModule Pets { get; }
	internal QuestModule Quests { get; }
	internal ItemModule Items { get; }

	internal GameConfigService Config { get; }
	internal SaveService Storage { get; }
	internal CurrencyService Wallet { get; }
	internal InventoryService Inventory { get; }
	internal RewardService Rewards { get; }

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

	private static readonly string[] BagCapacityKeys = new string[12]
	{
		"equipBagMax", "fashionBagMax", "itemBagMax", "consumablesBagMax", "featherBagMax", "itemWarehouseMax", "consumablesWarehouseMax", "superWareHouseItemBagMax", "superWareHouseConsumablesBagMax", "runeBagMax",
		"formationFlagBagMax", "petElfBagMax"
	};

	internal static readonly string[] EquipmentAttributeNames = new string[22]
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



	internal readonly ShopCatalog shopCatalog;

	internal readonly FashionCatalog fashionCatalog;

	internal readonly DungeonCatalog dungeonCatalog;

	internal readonly DropCatalog dropCatalog;

	internal readonly ExpCatalog expCatalog;

	internal readonly PetTrainingCatalog petTrainingCatalog;

	internal readonly EquipmentForgeCatalog equipmentForgeCatalog;

	internal readonly WingCatalog wingCatalog;

	internal readonly FairyCatalog fairyCatalog;

	internal readonly PowerAttributeCatalog powerAttributeCatalog;

	internal readonly TitleCatalog titleCatalog;

	internal readonly IReadOnlyDictionary<int, PetSeed> petDefinitions;


	internal readonly IReadOnlyDictionary<int, PetRelation> petRelations;

	internal readonly object stateGate = new object();

	internal JsonObject user;

	internal JsonObject info;

	internal JsonObject? activeCopy;

	internal int activeRecordIndex;

	internal string pendingMagicWeaponEntityId = string.Empty;

	internal JsonObject? pendingMagicWeapon;

	internal string pendingRuneEntityId = string.Empty;

	internal JsonObject? pendingRune;

	internal int MaxRoleLevel
	{
		get
		{
			int num = ParsePositiveInt(equipmentForgeCatalog.GetCommon("levelMax", 168.ToString(CultureInfo.InvariantCulture)));
			return Math.Min(expCatalog.MaxLevel, (num > 0) ? num : 168);
		}
	}

	internal JsonObject? FeatureRow(string table, int id) =>
		Config.Server(table)[id.ToString(CultureInfo.InvariantCulture)] as JsonObject;

	internal JsonObject FeatureTable(string table) => Config.Server(table);
	internal JsonObject ClientTable(string table) => Config.Client(table);

	internal GameState(string path, string configRoot)
	{
		Config = new GameConfigService(configRoot);
		Storage = new SaveService(this, path);
		Wallet = new CurrencyService(this);
		Inventory = new InventoryService(this);
		Rewards = new RewardService(this);
		Shop = new ShopModule(this);
		Character = new CharacterModule(this);
		Equipment = new EquipmentModule(this);
		Stages = new StageModule(this);
		Pets = new PetModule(this);
		Quests = new QuestModule(this);
		Items = new ItemModule(this);
		RegisterModules();
		shopCatalog = new ShopCatalog(Path.Combine(Config.Root, "Shop.json"));
		fashionCatalog = new FashionCatalog(Path.Combine(Config.Root, "Fashion.json"));
		dungeonCatalog = new DungeonCatalog(Path.Combine(Config.Root, "Dungeon.json"));
		dropCatalog = new DropCatalog(Path.Combine(Config.Root, "DropSvr.json"));
		expCatalog = new ExpCatalog(Path.Combine(Config.Root, "EXP.json"));
		petTrainingCatalog = new PetTrainingCatalog(Config.Root);
		equipmentForgeCatalog = new EquipmentForgeCatalog(Config);
		powerAttributeCatalog = new PowerAttributeCatalog(Path.Combine(Config.Root, "PowerAttribute.json"));
		titleCatalog = new TitleCatalog(Config);
		wingCatalog = new WingCatalog(Config.Root);
		fairyCatalog = new FairyCatalog(Config.Root);
		petDefinitions = LoadPetCatalog(Config.Root);
		petRelations = LoadPetRelations(Config.Root);
		Storage.Load();
		NormalizeUserRecords();
		NormalizeInfo(user);
		NormalizeForgeEquipmentState();
		NormalizeFashionExp();
		RefreshEquippedFashionBaoZhu();
		Quests.EnsureDailyTaskSpecial();
		Quests.EnsureQuestState();
		if (ReadInt(user, "recordCount", 0) > 0) Save();
	}

}
