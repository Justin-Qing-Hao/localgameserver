using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{

	// The client sums the flat attributes of every active halo, regardless of wear.
	internal void RefreshHalos()
	{
		var bag = info["halo"]["bag"].AsObject();
		if (bag.Count == 0) return;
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
			// Older saves placed upgrades on the equipped halo instead of their owner.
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
	}

}
