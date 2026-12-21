using System.IO;

/// <summary>主文件仅包含当前角色，测试换档还需要同目录下的独立存档快照。</summary>
internal static class SaveFixture
{
    internal static void Copy(string source, string target)
    {
        File.Copy(source, target);
        const string slots = "independent-records";
        var folder = Path.Combine(Path.GetDirectoryName(Path.GetFullPath(source)), slots);
        if (!Directory.Exists(folder)) return;
        var copy = Directory.CreateDirectory(Path.Combine(Path.GetDirectoryName(target), slots));
        foreach (var file in Directory.EnumerateFiles(folder, "slot-*.json"))
            File.Copy(file, Path.Combine(copy.FullName, Path.GetFileName(file)));
    }
}
