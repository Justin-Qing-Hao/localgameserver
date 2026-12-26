using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{

	// 该时装在当前阶级下，从基础值到满级阈值的进度跨度
	// 按累计经验算等级（不超过 refineMax）
	internal int FashionLevelOf(string grade, long exp, int refineMax)
	{
		int level = 0;
		for (int lv = 0; lv <= refineMax; lv++)
		{
			JsonObject? row = FeatureRow("FashionGrade", lv);
			if (row == null)
			{
				break;
			}
			if (exp >= ReadInt(row, grade, int.MaxValue))
			{
				level = lv;
			}
			else
			{
				break;
			}
		}
		return Math.Min(level, refineMax);
	}

	// 把 Fashion.json 里的属性复制到物品上（进阶/发放/修正共用）
	internal static void CopyFashionAttributes(JsonObject target, JsonObject? row)
	{
		if (row == null)
		{
			return;
		}
		string[] attributes = new string[26]
		{
			"hpMax", "mpMax", "atk", "phyDef", "magRes", "reHP", "reMP",
			"hit", "dodge", "critical", "toughness", "lucky", "guardian",
			"hpMaxAdd", "mpMaxAdd", "atkAdd", "phyDefAdd", "magResAdd", "reHPAdd", "reMPAdd",
			"hitAdd", "dodgeAdd", "criticalAdd", "toughnessAdd", "luckyAdd", "guardianAdd"
		};
		foreach (string attribute in attributes)
		{
			if (row[attribute] != null)
			{
				target[attribute] = ReadInt(row, attribute, 0);
			}
		}
		if (row["quality"] != null)
		{
			target["quality"] = ReadInt(row, "quality", ReadInt(target, "quality", 0));
		}
	}

}
