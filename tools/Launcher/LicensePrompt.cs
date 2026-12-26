using System;
using System.Drawing;
using System.IO;
using System.Security.Cryptography;
using System.Text;
using System.Windows.Forms;

// 与游戏服务端使用父子进程的标准流通信。激活码不写入命令行、日志或游戏目录。
internal static class LicensePrompt
{
    static readonly string DirectoryPath = Path.Combine(
        Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),"ZM5","License");

    static string Prompt(string machine, string message, bool retry)
    {
        using(var f = new Form {
            Text="造梦西游5 · 游戏激活", Font=new Font("Microsoft YaHei UI",10),
            StartPosition=FormStartPosition.CenterScreen, FormBorderStyle=FormBorderStyle.FixedDialog,
            MaximizeBox=false, MinimizeBox=false, ClientSize=new Size(528,329),
            AutoScaleMode=AutoScaleMode.Dpi, BackColor=Color.White
        })
        {
            var label=new Label { Text="将机器码发给管理员，获取本机激活码", Left=24, Top=19,
                AutoSize=true, Font=new Font(f.Font.FontFamily,13,FontStyle.Bold) };
            var id=new TextBox { Left=24,Top=65,Width=363,ReadOnly=true,Text=machine,TabStop=false };
            var copy=new Button { Left=395,Top=61,Width=108,Height=33,Text="复制机器码" };
            copy.Click+=delegate { try { Clipboard.SetText(machine); copy.Text="已复制"; }
                catch { id.SelectAll(); id.Focus(); } };
            var tip=new Label { Left=24,Top=103,Width=485,Height=44,ForeColor=Color.SlateGray,
                Text="机器码由网卡 MAC 地址生成。首次激活、启动及运行中会联网校验。\n授权服务会记录机器码与校验时间，不接收原始 MAC 或游戏存档。" };
            var input=new TextBox { Left=24,Top=157,Width=479,MaxLength=60,CharacterCasing=CharacterCasing.Upper };
            var status=new Label { Left=24,Top=196,Width=479,Height=55,
                ForeColor=message=="" ? Color.SlateGray : Color.Firebrick,
                Text=message==""?"请在上方输入激活码，成功后将加密保存在当前 Windows 账户。":message };
            var cancel=new Button { Left=235,Top=266,Width=110,Height=40,Text="取消",DialogResult=DialogResult.Cancel };
            var go=new Button { Left=354,Top=266,Width=149,Height=40,Text=retry?"重试验证":"激活并启动",
                BackColor=Color.FromArgb(34,76,163),ForeColor=Color.White,FlatStyle=FlatStyle.Flat };
            go.Click+=delegate {
                string value=input.Text.Trim().Replace("-","").Replace(" ","").ToUpperInvariant();
                if(value=="" && retry) { f.Tag=""; }
                else if (value.Length==32 && Array.TrueForAll(value.ToCharArray(),Uri.IsHexDigit)) {
                    using(var sha=SHA256.Create())
                        f.Tag=BitConverter.ToString(sha.ComputeHash(Encoding.ASCII.GetBytes(value))).Replace("-","");
                }
                else { status.ForeColor=Color.Firebrick; status.Text="请输入完整的 32 位激活码，可以包含分隔短横线。";return; }
                f.DialogResult=DialogResult.OK;
            };
            f.Controls.AddRange(new Control[]{label,id,copy,tip,input,status,cancel,go});
            f.AcceptButton=go; f.CancelButton=cancel; f.ActiveControl=input;
            return f.ShowDialog()==DialogResult.OK ? (string)f.Tag : null;
        }
    }

    [STAThread]
    static int Main(string[] args)
    {
        Application.EnableVisualStyles();
        if(args.Length==1 && (args[0]=="--revoked" || args[0]=="--offline"))
        {
            MessageBox.Show(args[0]=="--revoked"
                ? "授权已失效，游戏服务已停止。请关闭客户端，重新启动并输入管理员新发的激活码。"
                : "连续 3 分钟无法校验授权，游戏服务已停止。请检查网络，关闭客户端后重新启动。",
                "游戏授权",MessageBoxButtons.OK,MessageBoxIcon.Information);
            return 0;
        }
        if(args.Length!=1 || args[0].Length!=32 || !Array.TrueForAll(args[0].ToCharArray(),Uri.IsHexDigit))return 1;
        string machine=args[0],file=Path.Combine(DirectoryPath,machine+".bin");
        byte[] entropy=Encoding.ASCII.GetBytes(machine);
        string proof=null, message="";
        try {
            if(File.Exists(file)) proof=Encoding.ASCII.GetString(ProtectedData.Unprotect(File.ReadAllBytes(file),entropy,DataProtectionScope.CurrentUser));
        } catch(CryptographicException) { } catch(IOException) { }
        if(proof!=null && (proof.Length!=64||!Array.TrueForAll(proof.ToCharArray(),Uri.IsHexDigit)))proof=null;
        bool cached=proof!=null;
        while(true)
        {
            if(proof==null || message!="")
            {
                string input=Prompt(machine,message,proof!=null);
                if(input==null)return 3;
                if(input!=""){proof=input;cached=false;}
            }
            Console.WriteLine(proof);
            Console.Out.Flush();
            string result=Console.ReadLine();
            if(result=="Active")
            {
                if(!cached)
                {
                    try {
                        Directory.CreateDirectory(DirectoryPath);
                        File.WriteAllBytes(file,ProtectedData.Protect(Encoding.ASCII.GetBytes(proof),entropy,DataProtectionScope.CurrentUser));
                    } catch(Exception) { MessageBox.Show("激活通过，但无法保存到本机。下次启动需重新输入。","游戏激活"); }
                }
                return 0;
            }
            if(result=="Denied")
            {
                message=cached?"原授权已失效，请联系管理员取得新激活码。":"激活码无效、已作废或与本机不匹配。";
                if(cached) {try { File.Delete(file); } catch(IOException) { } }
                cached=false;proof=null;
            }
            else if(result=="Unavailable")
                message="无法验证授权。请检查网络和授权服务，恢复后点击重试。";
            else return 1;
        }
    }
}
