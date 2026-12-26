using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Text;

internal static class ConfigFiles
{
	internal const string ClientFolder = "cg1_20261214_1_newConfig";

	private static string Resolve(string path)
	{
		if (File.Exists(path)) return path;
		string root = Path.GetDirectoryName(path);
		string unpacked = Path.Combine(root, "game-config", Path.GetFileName(path));
		if (File.Exists(unpacked) || File.Exists(Path.Combine(root, "game-config.zip"))) return unpacked;
		return Path.Combine(root, ClientFolder, Path.GetFileName(path));
	}

	internal static bool Exists(string path)
	{
		if (File.Exists(Resolve(path)))
		{
			return true;
		}
		string text = Path.Combine(Path.GetDirectoryName(path), "game-config.zip");
		if (!File.Exists(text))
		{
			return false;
		}
		using ZipArchive zipArchive = ZipFile.OpenRead(text);
		return zipArchive.GetEntry(Path.GetFileName(path)) != null;
	}

	internal static string ReadAllText(string path)
	{
		string resolved = Resolve(path);
		if (File.Exists(resolved))
		{
			return File.ReadAllText(resolved, Encoding.UTF8);
		}
		using ZipArchive zipArchive = ZipFile.OpenRead(Path.Combine(Path.GetDirectoryName(path), "game-config.zip"));
		using StreamReader streamReader = new StreamReader((zipArchive.GetEntry(Path.GetFileName(path)) ?? throw new FileNotFoundException("Configuration table was not found", path)).Open(), Encoding.UTF8);
		return streamReader.ReadToEnd();
	}

	internal static IEnumerable<string> ReadLines(string path)
	{
		using StringReader reader = new StringReader(ReadAllText(path));
		while (true)
		{
			string text = reader.ReadLine();
			if (text != null)
			{
				yield return text;
				continue;
			}
			break;
		}
	}
}
