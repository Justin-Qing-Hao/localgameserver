using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text.Json.Nodes;

internal static class ClientTitleCompatibility
{
	internal static bool IsSupported(int id)
	{
		return "|140001001|140001002|140001003|140001004|140001005|140001006|140002001|140002002|140002003|140002004|140003001|140003002|140003003|140003004|140003005|140003006|140003007|140003008|140003009|140003010|140003011|140004001|140004002|140004003|140004004|140004005|140004006|140004007|140004008|140004009|140004010|140004011|140004012|140005001|140005002|140005003|140005004|140005005|140005006|140005007|140005008|140005009|140006001|140006002|140006003|140006004|140007001|140007002|140007003|140007004|140007005|140007006|140007007|140007008|140007009|140007010|140007011|140007012|140008001|140008002|140008003|140008004|140009001|140009002|140009003|140009004|140009005|140009006|140009007|140009008|140009009|140009010|140009011|140009012|140010001|140010002|140010003|140010004|140010005|140010006|140010007|140010008|140010009|140010010|140010011|140011001|140011002|140011003|140011004|140011005|140012001|140012002|140012003|140013001|140013002|140013003|140013004|140013005|140013006|140013007|140013008|140013009|140013010|140013011|140013012|140014001|140014002|140014003|140014004|140014005|140014006|140014007|140014008|140015001|140015002|140015003|140015004|140015005|140015006|140015007|140015008|140016001|140016002|140016003|140016004|140016005|140016006|140016007|140016008|140016009|140016010|140016011|140016012|140017001|140017002|140017003|140017004|140018001|140018002|140019001|140019002|140020001|140020002|140021001|140022001|140022002|140023001|140024001|140024002|140025001|140026001|140026002|140026003|140026004|140026005|140026006|140026007|140027001|140027002|140027003|140027004|140027005|140027006|140027007|140027008|140027009|140028001|140028002|140029001|140030001|140030002|140030003|140030004|140030005|140030006|140030007|140030008|140031001|140031002|140032001|140032002|140033001|140034001|140034002|140035001|".Contains("|" + id.ToString(CultureInfo.InvariantCulture) + "|", StringComparison.Ordinal);
	}

	internal static bool AcceptCatalog(int id)
	{
		if (IsSupported(id))
		{
			return true;
		}
		DiagnosticLog.Write("[title-compat] skipped unsupported catalog title " + id);
		return false;
	}

	private static bool Invalid(JsonNode node)
	{
		if (!(node is JsonObject jsonObject))
		{
			return node != null;
		}
		int result;
		return !int.TryParse(jsonObject["id"]?.ToString(), NumberStyles.Integer, CultureInfo.InvariantCulture, out result) || !IsSupported(result);
	}

	private static void CleanEquipment(JsonObject role)
	{
		if (role?["equipments"] is JsonObject jsonObject && Invalid(jsonObject["title"]))
		{
			DiagnosticLog.Write("[title-compat] removed unsupported equipped title " + jsonObject["title"]);
			jsonObject.Remove("title");
		}
	}

	internal static void CleanInfo(JsonObject info)
	{
		if (info == null)
		{
			return;
		}
		if (((info["bag"] is JsonObject jsonObject2) ? jsonObject2["title"] : null) is JsonObject jsonObject)
		{
			List<string> list = new List<string>();
			foreach (KeyValuePair<string, JsonNode> item in jsonObject)
			{
				if (Invalid(item.Value))
				{
					list.Add(item.Key);
				}
			}
			foreach (string item2 in list)
			{
				DiagnosticLog.Write("[title-compat] removed unsupported saved title " + item2);
				jsonObject.Remove(item2);
			}
		}
		CleanEquipment(info["p1"] as JsonObject);
		CleanEquipment(info["p2"] as JsonObject);
		if (!(info["roleLoadouts"] is JsonObject jsonObject3))
		{
			return;
		}
		foreach (KeyValuePair<string, JsonNode> item3 in jsonObject3)
		{
			CleanEquipment(item3.Value as JsonObject);
		}
	}
}
