using System;
using System.IO;
using System.Text.Json.Nodes;

/// <summary>主文件保存账户与当前角色，独立快照保存其他角色。两种文件沿用原有 JSON 结构。</summary>
internal sealed class SaveService(GameState state, string path)
{
    internal void Load()
    {
        JsonObject document;
        try
        {
            document = JsonNode.Parse(File.ReadAllText(path)) as JsonObject;
        }
        catch (FileNotFoundException)
        {
            state.user = GameState.CreateUser();
            state.info = GameState.CreateInfo(state.user);
            return;
        }
        catch (System.Text.Json.JsonException error)
        {
            throw new InvalidDataException($"存档 JSON 无效，已保留原文件 {path}", error);
        }

        // 已有文件损坏、被占用或不可读时禁止退回空白账户，避免下一次保存覆盖玩家进度。
        if (document?["user"] is not JsonObject user || document["info"] is not JsonObject info)
            throw new InvalidDataException($"存档结构无效，已保留原文件 {path}");
        state.user = user;
        state.info = info;
    }

    internal void Save()
    {
        lock (state.stateGate)
        {
            // 成就统计依赖背包容量，任务校正必须在主线进度同步之前执行。
            RecordHandlerContract.Normalize(state, state.info);
            AchievementHandlerContract.BeforeSave(state);
            QuestRecovery.Normalize(state);
            ProgressConsistency.Normalize(state);
            SnapshotWriter.WriteAtomic(path, output => SnapshotWriter.WriteDocument(output, state.user, state.info));
        }
    }

    private string SlotPath(string key)
    {
        if (!key.StartsWith("slot-", StringComparison.Ordinal) || !Guid.TryParseExact(key[5..], "N", out _))
            throw new InvalidDataException("存档编号无效");
        return Path.Combine(Path.GetDirectoryName(path), "independent-records", key + ".json");
    }

    /// <summary>仅未初始化的档位允许缺少快照。已有角色丢失快照时中止切档，避免用新角色覆盖旧进度。</summary>
    internal JsonObject ReadSlot(string key, bool initialized)
    {
        string file = SlotPath(key);
        if (!File.Exists(file))
        {
            if (initialized) throw new InvalidDataException("已创建的独立存档缺少快照");
            return null;
        }
        if (JsonNode.Parse(File.ReadAllText(file)) is not JsonObject slot ||
            GameState.ReadInt(slot, "__snapshotVersion", 0) != 2 ||
            slot["info"] is not JsonObject || slot["account"] is not JsonObject)
            throw new InvalidDataException("独立存档快照无效");
        return slot;
    }

    internal void WriteSlot(string key, JsonObject snapshot)
    {
        var file = SlotPath(key);
        Directory.CreateDirectory(Path.GetDirectoryName(file));
        SnapshotWriter.WriteAtomic(file, output =>
        {
            using var writer = new System.Text.Json.Utf8JsonWriter(output);
            snapshot.WriteTo(writer);
        });
    }

    // 编辑器只写校验过的副本，不执行日常重置和任务结算。跨档编辑还要同步主文件中的角色摘要、共享钱包。
    internal string SaveEdited(string key, JsonObject slot)
    {
        string stamp = DateTime.Now.ToString("yyyyMMdd-HHmmss-fff") + "-" + Guid.NewGuid().ToString("N")[..6];
        string backup = Path.Combine(Path.GetDirectoryName(path), "editor-backups", stamp);
        Directory.CreateDirectory(backup);
        File.Copy(path, Path.Combine(backup, "savegame.json"));
        string old = null;
        if (slot != null)
        {
            string dir = Directory.CreateDirectory(Path.Combine(backup,"independent-records")).FullName;
            old = Path.Combine(dir, Path.GetFileName(SlotPath(key)));
            File.Copy(SlotPath(key), old);
            WriteSlot(key, slot);
        }
        try
        {
            SnapshotWriter.WriteAtomic(path, output => SnapshotWriter.WriteDocument(output, state.user, state.info));
        }
        catch
        {
            if (old != null)
                SnapshotWriter.WriteAtomic(SlotPath(key), output => { using var stream = File.OpenRead(old); stream.CopyTo(output); });
            throw;
        }
        return stamp;
    }
}
