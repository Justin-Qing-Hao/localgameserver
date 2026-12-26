using System;
using System.IO;
using System.Text;

internal static class RuntimeRepair
{
	private static readonly object Gate = new object();


	internal static void WriteLog(string text)
	{
		if (text == null || (!text.StartsWith("[state]", StringComparison.Ordinal) && !text.StartsWith("[request exception]", StringComparison.Ordinal) && !text.StartsWith("[local]", StringComparison.Ordinal) && text.IndexOf("failed", StringComparison.OrdinalIgnoreCase) < 0 && text.IndexOf("error", StringComparison.OrdinalIgnoreCase) < 0 && text.IndexOf("missing", StringComparison.OrdinalIgnoreCase) < 0))
		{
			return;
		}
		try
		{
			lock (Gate)
			{
				string text2 = Path.Combine(AppContext.BaseDirectory, "data");
				Directory.CreateDirectory(text2);
				string text3 = Path.Combine(text2, "diagnostics.log");
				if (File.Exists(text3) && new FileInfo(text3).Length > 1048576)
				{
					File.Move(text3, text3 + ".previous", overwrite: true);
				}
				File.AppendAllText(text3, DateTimeOffset.Now.ToString("yyyy-MM-dd HH:mm:ss.fff zzz") + " " + text + Environment.NewLine, Encoding.UTF8);
			}
		}
		catch
		{
		}
	}

	internal static void LogException(Exception error)
	{
		WriteLog("[request exception] " + error.ToString());
	}
}
