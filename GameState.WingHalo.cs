using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{

	// 客户端会累加所有已激活光环的固定属性，未穿戴的光环也参与计算。
	internal void RefreshHalos()
	{
		var bag = info["halo"]["bag"].AsObject();
		if (bag.Count == 0)
		{
			SyncHaloAppearance();
			return;
		}
		var halos = ClientTable("Halo");
		var skins = ClientTable("HaloFacade");
		var nodes = ClientTable("HaloTrain");
		var bonuses = new Dictionary<string,List<JsonObject>>();
		foreach (var (key, value) in bag)
		{
			if (value is not JsonObject item || halos[key] is not JsonObject config) continue;
			item["quality"] = config["quality"].DeepClone();
			item["resourceId"] = config["resourceId"].DeepClone();
			EnsureObjectOn(item,"facades");
			EnsureObjectOn(item,"train");
			string initial = config["initFacadeIdID"].ToString();
			var facades = item["facades"].AsObject();
			facades[initial] = 1;
			bonuses[key] = new List<JsonObject> { config };
			// 旧档把培养记录写在穿戴的光环上，读取时按实际归属纠正。
			void Collect(string field, JsonObject table, Func<string,JsonObject,string> owner)
			{
				var entries = item[field].AsObject();
				foreach (var (id, data) in entries.ToArray())
				{
					if (table[id] is not JsonObject row || data == null) continue;
					string target = owner(id,row);
					if (target == key) continue;
					if (bag[target] is not JsonObject other) continue;
					EnsureObjectOn(other,field);
					other[field][id] ??= data.DeepClone();
					entries.Remove(id);
				}
			}
			Collect("train",nodes,(id,_) => id.Split('_')[0]);
			Collect("facades",skins,(_,row) => row["haloId"].ToString());
			if (facades[ReadString(item,"haloFacade","")] == null)
				item["haloFacade"] = config["initFacadeIdID"].DeepClone();
		}
		foreach (var (key,rows) in bonuses)
		{
			var item = bag[key].AsObject();
			foreach (var node in item["train"].AsObject())
				if (node.Key.StartsWith(key+"_",StringComparison.Ordinal) && nodes[node.Key] is JsonObject nodeRow)
					rows.Add(nodeRow);
			foreach (var skin in item["facades"].AsObject())
				if (skins[skin.Key] is JsonObject skinRow && skinRow["haloId"].ToString()==key && skin.Value != null)
					rows.Add(skinRow);
			foreach (string attr in CombatPowerService.RoleKeys)
				item[attr] = rows.Sum(row => ReadInt(row,attr,0));
		}
		SyncHaloAppearance();
	}

	// 穿戴和外观由存档共用，显示开关属于角色。隐藏时保留外观编号和所有属性。
	private void SyncHaloAppearance()
	{
		var halo = info["halo"].AsObject();
		int body = ReadInt(halo, "body", -1);
		var equipped = halo["bag"]?[body.ToString(CultureInfo.InvariantCulture)] as JsonObject;
		int facade = equipped == null ? -1 : ReadInt(equipped, "haloFacade", -1);
		foreach (string key in new[] { "p1", "p2" })
		{
			if (info[key] is not JsonObject role) continue;
			role["showHalo"] = ReadInt(role, "showHalo", 1) == 0 ? 0 : 1;
			role["haloId"] = equipped == null ? -1 : body;
			role["haloFacadeId"] = facade;
		}
	}

}
