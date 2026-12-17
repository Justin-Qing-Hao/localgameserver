using System;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.NetworkInformation;
using System.Threading;
using System.Windows.Forms;

internal static class Launcher
{
    const string Url = "http://127.0.0.1:8000/index.html";
    static bool Listening(int port)
    {
        return IPGlobalProperties.GetIPGlobalProperties().GetActiveTcpListeners()
            .Any(x => x.Port == port && (x.Address.Equals(IPAddress.Loopback) || x.Address.Equals(IPAddress.Any)));
    }

    static bool Ready()
    {
        if (!Listening(3010) || !Listening(8000) || !Listening(843)) return false;
        var request = (HttpWebRequest)WebRequest.Create(Url);
        request.Proxy = null;
        request.AllowAutoRedirect = false;
        request.Timeout = request.ReadWriteTimeout = 1500;
        try
        {
            using (var response = request.GetResponse())
            using (var reader = new StreamReader(response.GetResponseStream()))
                return reader.ReadToEnd().Contains("game.swf");
        }
        catch (WebException) { return false; }
    }

    static bool Running(string file)
    {
        foreach (var process in Process.GetProcessesByName("LocalGameServer"))
        using (process)
        {
            try { if (String.Equals(process.MainModule.FileName, file, StringComparison.OrdinalIgnoreCase)) return true; }
            catch (InvalidOperationException) { }
        }
        return false;
    }

    [STAThread]
    static int Main(string[] args)
    {
        bool check = args.Contains("--check");
        try
        {
            bool first;
            using (var guard = new Mutex(true, @"Local\ZM5LocalLauncher", out first))
            {
                if (!first) return 0;
                string root = AppDomain.CurrentDomain.BaseDirectory;
                string server = Path.Combine(root, "net8.0", "LocalGameServer.exe");
                string client = Path.Combine(root, "air_app");
                string browser = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ProgramFilesX86),
                    "FlashGameBrowser", "FFBrowser.exe");
                foreach (string file in new[]{server, Path.Combine(client,"index.html"), Path.Combine(client,"game.swf"),browser})
                    if (!File.Exists(file)) throw new FileNotFoundException("找不到文件 " + file);
                if (!Running(server))
                {
                    if (check) return 2;
                    foreach (int port in new[]{8000,3010,843})
                        if (Listening(port)) throw new IOException("端口 " + port + " 已被占用，请检查其他服务端。");
                    Process.Start(new ProcessStartInfo(server, "\"" + client + "\"") {
                        WorkingDirectory=Path.GetDirectoryName(server), UseShellExecute=false,
                        CreateNoWindow=true, WindowStyle=ProcessWindowStyle.Hidden
                    }).Dispose();
                }
                var timer=Stopwatch.StartNew();
                while (!Ready())
                {
                    if (timer.Elapsed.TotalSeconds>25 || !Running(server))
                        throw new IOException("服务端未就绪，请查看 net8.0\\data\\diagnostics.log。");
                    Thread.Sleep(250);
                }
                if (!check)
                    Process.Start(new ProcessStartInfo(browser,Url) {
                        WorkingDirectory=Path.GetDirectoryName(browser), UseShellExecute=false
                    }).Dispose();
                return 0;
            }
        }
        catch (Exception ex)
        {
            if (!check) MessageBox.Show(ex.Message,"游戏启动失败",MessageBoxButtons.OK,MessageBoxIcon.Error);
            return 1;
        }
    }
}
