internal static class DiagnosticLog
{
	internal static void Write(string message)
	{
		RuntimeRepair.WriteLog(message);
	}
}
