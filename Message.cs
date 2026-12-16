using System.Text.Json.Nodes;

internal readonly record struct Message(int Type, int Id, string Route, JsonObject Payload);
