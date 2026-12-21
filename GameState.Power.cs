using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{

	internal double GetEffectiveRoleAttribute(JsonObject p1, string attribute)
	{
		return CollectionBonus.RoleAttribute(this, p1, attribute) + FairyHaloBonus(p1, attribute);
	}

	private int FairyHaloBonus(JsonObject role, string attribute)
	{
		int index = ReferenceEquals(role, info["p2"]) ? 1 : ReadInt(role, "ps", 1) - 1;
		var seen = new System.Collections.Generic.HashSet<string>();
		int total = 0;
		void Add(JsonObject fairy)
		{
			if (fairy == null || ReadInt(fairy, "index", index) != index) return;
			int id = ReadInt(fairy, "id", 0);
			int level = ReadInt(fairy, "haloLevel", 0);
			if (level <= 0 || !seen.Add(ReadString(fairy, "entityId", id.ToString()))) return;
			for (int i = 1; i <= level; i++)
			{
				var halo = fairyCatalog.GetHalo(id, i);
				if (halo == null) break;
				if (halo.AttributeT == attribute) total += halo.AttributeV;
			}
		}
		Add(role["equipments"]?["fairy"] as JsonObject);
		if (info["bag"]?["fairy"] is JsonObject bag)
			foreach (var entry in bag) Add(entry.Value as JsonObject);
		return total;
	}

	private static bool IsRoleEquipmentForPower(string slot, JsonObject item)
	{
		if (string.Equals(slot, "pet", StringComparison.OrdinalIgnoreCase))
		{
			return false;
		}
		string a = ReadString(item, "type", string.Empty);
		if (string.Equals(a, "wing", StringComparison.OrdinalIgnoreCase) || string.Equals(a, "halo", StringComparison.OrdinalIgnoreCase) || string.Equals(a, "formationFlag", StringComparison.OrdinalIgnoreCase) || string.Equals(a, "fairy", StringComparison.OrdinalIgnoreCase) || string.Equals(a, "pet", StringComparison.OrdinalIgnoreCase))
		{
			return false;
		}
		if (a == "weaponSpirit") return true;
		if (string.Equals(a, "fashion", StringComparison.OrdinalIgnoreCase) || string.Equals(a, "equipment", StringComparison.OrdinalIgnoreCase) || string.Equals(a, "amulet", StringComparison.OrdinalIgnoreCase))
		{
			return true;
		}
		if (string.Equals(a, "title", StringComparison.OrdinalIgnoreCase))
		{
			return ReadInt(item, "status", 1) > 0;
		}
		string text = ReadString(item, "part", string.Empty);
		if (string.Equals(text, "title", StringComparison.OrdinalIgnoreCase))
		{
			return ReadInt(item, "status", 1) > 0;
		}
		switch (text)
		{
		case "amulet":
		case "helmet":
		case "weapon":
		case "armor":
		case "title":
		case "necklace":
		case "ornament":
		case "ring":
		case "amulet2":
		case "fashionWeapon":
		case "fashionArmor":
		case "fashionHelmet":
			return true;
		default:
			return false;
		}
	}

	internal static int ClampPowerToInt(double value)
	{
		if (double.IsNaN(value) || value <= 0.0)
		{
			return 0;
		}
		if (value >= 2147483647.0)
		{
			return int.MaxValue;
		}
		return (int)Math.Round(value, MidpointRounding.AwayFromZero);
	}

	internal int GetEquipmentAttributeTotal(JsonObject item, string attribute)
	{
		double num = ReadDouble(item, attribute, 0.0);
		if (equipmentForgeCatalog.TryGetEquipment(ReadInt(item, "id", 0), out JsonObject value) && double.TryParse(ReadString(value, attribute + "Add", "0"), NumberStyles.Float, CultureInfo.InvariantCulture, out var result))
		{
			num += Math.Round((double)Math.Max(0, ReadInt(item, "level", 0)) * result, MidpointRounding.AwayFromZero);
		}
		if (!(item["inlay"] is JsonObject source))
		{
			return checked((int)Math.Round(num, MidpointRounding.AwayFromZero));
		}
		foreach (var slot in source)
			if (slot.Value is JsonObject rune && ReadString(rune,"type","")=="rune")
				num += ReadDouble(rune,attribute,0);
		foreach (int item2 in source.Select((KeyValuePair<string, JsonNode> pair) => GetInlaidItemId(pair.Value)))
		{
			if (item2 > 0 && equipmentForgeCatalog.TryGetProp(item2, out JsonObject value2) && !(ReadString(value2, "attributeV1", string.Empty) != attribute))
			{
				int num2 = ReadInt(value2, "attributeV2", 0);
				int num3 = num2;
				if (ReadInt(item, "injectLevel", 0) > 0 && equipmentForgeCatalog.TryGetInject(ReadInt(item, "id", 0), ReadInt(item, "injectLevel", 0), out JsonObject value3))
				{
					num3 += (int)Math.Round((double)num2 * Math.Max(0.0, ReadDouble(value3, attribute, 0.0)), MidpointRounding.AwayFromZero);
				}
				int num4 = ReadInt(value, "equExtractId", 0);
				if (item["extract"] is JsonObject obj && ReadInt(obj, "level", 0) > 0 && num4 > 0 && equipmentForgeCatalog.TryGetExtract(num4, out JsonObject value4))
				{
					int index = Math.Max(0, ReadInt(obj, "level", 0));
					double val = ReadIndexedDouble(value4, attribute, index, 0.0);
					num3 += (int)Math.Round((double)num2 * Math.Max(0.0, val), MidpointRounding.AwayFromZero);
				}
				num += (double)num3;
			}
		}
		if (item["recast"] is JsonObject jsonObject)
		{
			num += Math.Round(ReadDouble(jsonObject[attribute]?.AsObject(), "add", 0.0), MidpointRounding.AwayFromZero);
		}
		if (ReadString(item, "type", string.Empty) == "fashion")
		{
			JsonObject? fashionRow = FeatureRow("Fashion", ReadInt(item, "id", 0));
			if (fashionRow != null && double.TryParse(ReadString(fashionRow, attribute + "Add", "0"), NumberStyles.Float, CultureInfo.InvariantCulture, out double add))
			{
				num += Math.Round((double)(Math.Max(0, ReadInt(item, "level", 0)) % 6) * add, MidpointRounding.AwayFromZero);
			}
			int baoZhuLevel = ReadInt(item, "baoZhuLv", 0);
			if (baoZhuLevel <= 0)
			{
				baoZhuLevel = ReadInt(info["p1"]?["baoZhu"] as JsonObject, "lv", 0);
			}
			JsonObject? extract = FeatureRow("FashionExtract", 1);
			string[] basicAtt = ReadString(extract, "basicAtt", string.Empty).Split(';', StringSplitOptions.RemoveEmptyEntries);
			if (baoZhuLevel > 0 && baoZhuLevel < basicAtt.Length && double.TryParse(basicAtt[baoZhuLevel], NumberStyles.Float, CultureInfo.InvariantCulture, out double ratio))
			{
				num += Math.Round(num * ratio, MidpointRounding.AwayFromZero);
			}
		}
		return checked((int)Math.Round(num, MidpointRounding.AwayFromZero));
	}

	private static (string Attribute, int Value) HeartAttribute(int heartId)
	{
		return heartId switch
		{
			10001 => (Attribute: "hpMax", Value: 100), 
			10002 => (Attribute: "mpMax", Value: 50), 
			10003 => (Attribute: "atk", Value: 10), 
			10004 => (Attribute: "phyDef", Value: 2), 
			10005 => (Attribute: "reHP", Value: 2), 
			10006 => (Attribute: "reMP", Value: 1), 
			_ => (Attribute: "hpMax", Value: 0), 
		};
	}

	internal static JsonObject BasicAttributeGive(string attribute, int value)
	{
		return new JsonObject
		{
			["type"] = "basic",
			["subType"] = attribute,
			["count"] = value
		};
	}

	internal double GetEffectiveRoleAttributeBeforeLocalMaxCollection(JsonObject role, string attribute)
	{
		double num = Math.Max(0.0, ReadDouble(role, attribute, 0.0)) + WingAttribute(role, attribute);
		if (role["secretSkill"] is JsonObject secrets)
			foreach (var group in secrets)
				if (group.Value is JsonObject books)
					foreach (var book in books)
						if (book.Value is JsonObject data && ReadInt(data,"equip",0)==1)
							num += Math.Floor(ReadDouble(data,attribute,0)+0.5);
		if (info["halo"]?["bag"] is JsonObject halos)
			foreach (var pair in halos)
				if (pair.Value is JsonObject halo) num += ReadDouble(halo,attribute,0);
		if (attribute is "hpMax" or "mpMax" or "atk" or "phyDef")
		{
			var config = FeatureRow("Role", ReadInt(role,"charId",0));
			num += Math.Max(0, ReadInt(role,"level",1)-1) * ReadDouble(config,attribute+"Add",0);
		}
		if (info["formation"] is JsonObject flags)
		{
			foreach (var pair in flags)
			{
				if (pair.Value is JsonObject flag && flag["id"] != null)
					num += Math.Max(0, ReadDouble(flag, attribute, 0));
			}
		}
		if (!(role["equipments"] is JsonObject jsonObject))
		{
			return num;
		}
		foreach (KeyValuePair<string, JsonNode> item2 in jsonObject)
		{
			if (item2.Value is JsonObject item && IsRoleEquipmentForPower(item2.Key, item))
			{
				num += (double)Math.Max(0, GetEquipmentAttributeTotal(item, attribute));
			}
		}
		return num + CollectionBonus.FashionSuit(this,role,attribute);
	}
}
