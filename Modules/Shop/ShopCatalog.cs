using System;
using System.Collections.Generic;

internal sealed class ShopCatalog
{
	private readonly Dictionary<int, MallGood> goods = new Dictionary<int, MallGood>();

	internal ShopCatalog(string path)
	{
		Load(path);
		DiagnosticLog.Write($"[shop] loaded {goods.Count} purchasable entries from {path}");
	}

	internal bool TryGet(int shopId, out MallGood good)
	{
		return goods.TryGetValue(shopId, out good);
	}

	private void Load(string path)
	{
		if (!ConfigFiles.Exists(path))
		{
			return;
		}
		string text = null;
		Dictionary<string, string> dictionary = null;
		foreach (string item in ConfigFiles.ReadLines(path))
		{
			string text2 = item.Trim();
			if (text == null)
			{
				if (text2.StartsWith('"') && text2.EndsWith("{", StringComparison.Ordinal))
				{
					int num = text2.IndexOf('"', 1);
					if (num > 1)
					{
						text = text2.Substring(1, num - 1);
						dictionary = new Dictionary<string, string>(StringComparer.Ordinal);
					}
				}
			}
			else if ((text2 == "}," || text2 == "}") ? true : false)
			{
				Add(text, dictionary);
				text = null;
				dictionary = null;
			}
			else
			{
				if (!text2.StartsWith('"'))
				{
					continue;
				}
				int num2 = text2.IndexOf('"', 1);
				if (num2 <= 1)
				{
					continue;
				}
				int num3 = text2.IndexOf(':', num2 + 1);
				if (num3 < 0)
				{
					continue;
				}
				string key = text2.Substring(1, num2 - 1);
				string text3 = text2;
				int num4 = num3 + 1;
				string text4 = text3.Substring(num4, text3.Length - num4).Trim().TrimEnd(',')
					.Trim();
				if (text4.Length >= 2 && text4[0] == '"')
				{
					string text5 = text4;
					if (text5[text5.Length - 1] == '"')
					{
						text3 = text4;
						text4 = text3.Substring(1, text3.Length - 1 - 1);
					}
				}
				dictionary[key] = text4;
			}
		}
	}

	private void Add(string key, Dictionary<string, string> fields)
	{
		if (!int.TryParse(key, out var result))
		{
			return;
		}
		bool flag = !fields.TryGetValue("consume_subType", out string value);
		if (!flag)
		{
			bool flag2 = ((value == "null" || value == "-1") ? true : false);
			flag = flag2;
		}
		if (flag)
		{
			return;
		}
		flag = !fields.TryGetValue("sell_type", out string value2);
		if (!flag)
		{
			bool flag2 = ((value2 == "null" || value2 == "-1") ? true : false);
			flag = flag2;
		}
		if (!flag && TryInt(fields, "consume_count", out var value3) && value3 >= 0 && TryInt(fields, "sell_subType", out var value4) && value4 > 0)
		{
			if (!TryInt(fields, "sell_count", out var value5) || value5 <= 0)
			{
				value5 = 1;
			}
			string valueOrDefault = fields.GetValueOrDefault("consume_type", "coin");
			goods[result] = new MallGood(result, valueOrDefault, value, value3, value2, value4, value5);
		}
	}

	private static bool TryInt(Dictionary<string, string> fields, string key, out int value)
	{
		return int.TryParse(fields.GetValueOrDefault(key), out value);
	}
}
