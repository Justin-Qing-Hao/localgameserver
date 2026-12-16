using System.Reflection;
using System.Text.Json.Nodes;

internal static class RuntimeStateGuard
{

	private static readonly string[] Nodes = new string[3] { "activeCopy", "pendingMagicWeapon", "pendingRune" };

	private static readonly string[] Strings = new string[2] { "pendingMagicWeaponEntityId", "pendingRuneEntityId" };

	private static object Get(object state, string name)
	{
		return state.GetType().GetField(name, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic).GetValue(state);
	}

	private static void Set(object state, string name, object value)
	{
		state.GetType().GetField(name, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic).SetValue(state, value);
	}

	internal static JsonObject Capture(object state)
	{
		JsonObject jsonObject = new JsonObject { ["activeRecordIndex"] = (int)Get(state, "activeRecordIndex") };
		string[] nodes = Nodes;
		foreach (string text in nodes)
		{
			jsonObject[text] = ((JsonObject)Get(state, text))?.DeepClone();
		}
		string[] strings = Strings;
		foreach (string text2 in strings)
		{
			jsonObject[text2] = (string)Get(state, text2);
		}
		return jsonObject;
	}

	internal static void Restore(object state, JsonObject snapshot)
	{
		Set(state, "activeRecordIndex", snapshot["activeRecordIndex"].GetValue<int>());
		string[] nodes = Nodes;
		foreach (string text in nodes)
		{
			Set(state, text, snapshot[text]?.DeepClone()?.AsObject());
		}
		string[] strings = Strings;
		foreach (string text2 in strings)
		{
			Set(state, text2, snapshot[text2]?.GetValue<string>());
		}
	}

	internal static void Complete(object state, string route, JsonObject result, JsonObject snapshot)
	{
		if (!(result?["code"]?.ToString() != "200") && (!(route != "connector.entryHandler.entry") || (int)Get(state, "activeRecordIndex") != snapshot["activeRecordIndex"].GetValue<int>()))
		{
			string[] nodes = Nodes;
			foreach (string name in nodes)
			{
				Set(state, name, null);
			}
			string[] strings = Strings;
			foreach (string name2 in strings)
			{
				Set(state, name2, null);
			}
		}
	}
}
