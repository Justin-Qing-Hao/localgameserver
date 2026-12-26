using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text.Json.Nodes;

/// <summary>一个游戏实例共用一套配置。表按只读方式使用，写入角色、回包或派生表前先复制。</summary>
internal sealed class GameConfigService
{
    internal string Root { get; }
    private readonly Dictionary<(Source, string), JsonObject> tables = new();
    private readonly Lazy<JsonObject> mall;
    private enum Source { Server, Game, Client }

    internal GameConfigService(string root)
    {
        Root = Path.GetFullPath(root);
        // 商城有动态上架和限时规则，运行时视图不得改写原始表或其他游戏实例。
        mall = new Lazy<JsonObject>(() => FullMallContract.BuildCatalog(Game("Mall"), Game("Rune")));
    }

    internal JsonObject Mall => mall.Value;
    internal JsonObject Server(string name) => Read(Source.Server, name);
    internal JsonObject Game(string name) => Read(Source.Game, name);
    internal JsonObject Client(string name) => Read(Source.Client, name);

    // 兼容商城配置中的数字、整数字符串和 1.0 等旧表格式。
    internal static int Integer(JsonNode node, int fallback = -1) =>
        decimal.TryParse(node?.ToString(), NumberStyles.Float, CultureInfo.InvariantCulture, out var n)
        && n >= int.MinValue && n <= int.MaxValue && decimal.Truncate(n) == n ? (int)n : fallback;

    private static void ValidateName(string name)
    {
        if (string.IsNullOrWhiteSpace(name) || name.IndexOfAny(['/', '\\', ':']) >= 0)
            throw new ArgumentException("配置表名称无效", nameof(name));
    }

    internal bool Exists(string name)
    {
        ValidateName(name);
        return ConfigFiles.Exists(Path.Combine(Root, name + ".json"));
    }

    private JsonObject Read(Source source, string name)
    {
        ValidateName(name);
        lock (tables)
        {
            if (tables.TryGetValue((source, name), out var table)) return table;
            string file = name + ".json";
            string path = Path.Combine(Root, file);
            // 通用配置允许根目录覆盖。商城、任务等优先 game-config，宠物数据直接读客户端表。
            if (source == Source.Game)
            {
                string preferred = Path.Combine(Root, "game-config", file);
                if (File.Exists(preferred)) path = preferred;
            }
            if (source == Source.Client)
                path = Path.Combine(Root, ConfigFiles.ClientFolder, file);

            string json = source == Source.Client ? File.ReadAllText(path) : ConfigFiles.ReadAllText(path);
            table = JsonNode.Parse(json) as JsonObject ?? throw new InvalidDataException($"配置必须是对象 {path}");
            tables.Add((source, name), table);
            return table;
        }
    }
}
