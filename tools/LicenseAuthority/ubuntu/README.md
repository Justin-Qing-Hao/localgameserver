# Ubuntu 24.04 云授权服务

适用于 Ubuntu 24.04 LTS 的 amd64 和 arm64。云端只运行授权服务。游戏、玩家存档和充值仍在玩家 Windows 电脑。迁移保留原密钥、管理口令和已签发记录，不要运行 `--init`。

## 1. 准备云服务器

- 在云控制台确认公网 IP、登录用户名和 SSH 登录方式。以下示例使用 `ubuntu` 用户，若不同请替换。首次连接时通过云控制台核对 SSH 主机指纹。自定义 SSH 端口请相应设置 ssh 的 -p 和 scp 的 -P。
- 安全组及服务器防火墙只向你的管理 IP 开放 TCP 22。对玩家提供 HTTPS 时开放 TCP 80、443。不要开放 18751 或 18752。
- 有域名时把子域名 A 记录指向服务器公网 IP，未配置 IPv6 时不要添加 AAAA 记录。使用中国内地节点前确认域名备案要求。暂时没有域名可先用隧道做单机测试。
- 脚本默认使用 Ubuntu 软件源，需要能安装 aspnetcore-runtime-8.0、sqlite3、openssl、curl，以及公网模式的 caddy。缺包时检查 Ubuntu 24.04 的 main 和 universe 源。

## 2. 从自己电脑上传

在桌面「游戏授权管理」中运行「停止授权服务.cmd」，确认停止后再迁移。先把 `%LOCALAPPDATA%\ZM5-LicenseAuthority` 完整加密备份。请勿上传到网盘公开链接或发给玩家。以下命令在 **Windows PowerShell** 执行，替换第一行，并逐行确认无错误。若 SSH 必须用密钥，请先在本机 SSH 配置中设置 IdentityFile。

```powershell
$server = "ubuntu@服务器公网IP"
$package = Join-Path ([Environment]::GetFolderPath('DesktopDirectory')) '游戏授权管理\zm5-license-ubuntu24.tar.gz'
$data = Join-Path $env:LOCALAPPDATA 'ZM5-LicenseAuthority'
if (Get-Process LicenseAuthority -ErrorAction SilentlyContinue) { throw '先停本机授权服务' }
ssh $server 'umask 077; mkdir -p ~/zm5-deploy && mkdir -m 700 ~/zm5-deploy/import'
if ($LASTEXITCODE) { throw '先检查 SSH 登录及已有迁移目录' }
scp "$package" "${server}:zm5-deploy/"
if ($LASTEXITCODE) { throw '部署包上传失败' }
scp -r "$data" "${server}:zm5-deploy/import/"
if ($LASTEXITCODE) { throw '数据上传失败' }
ssh $server
```

## 3. 在 Ubuntu 终端安装

```bash
cd ~/zm5-deploy
tar -xzf zm5-license-ubuntu24.tar.gz
cd zm5-license
sha256sum -c SHA256SUMS
sudo bash install.sh - "$HOME/zm5-deploy/import/ZM5-LicenseAuthority"
```

看到“授权服务已启用”后，服务已注册为开机自启。安装器只从迁移目录复制四个必要文件。SSH 中转目录保留在服务器上，确认迁移成功后，将这份临时材料移出登录用户目录并妥善存放，例如首次执行 `sudo mv -T -n "$HOME/zm5-deploy/import" /root/zm5-import-backup` 并确认目标已保存。生产数据位于 `/var/lib/zm5-license`，由专用系统用户读写，程序位于 `/opt/zm5-license`。保持原 Windows 授权服务停止，避免双库分叉。

只有首次安装需要带迁移目录。后续更新先备份，解压新版后运行 `sudo bash install.sh`，自动保留云端数据库和现有 HTTPS 配置。若遇到未合并的 SQLite 日志，应先在原机正常停止并检查数据库，不能直接丢弃日志。

## 4. 本机管理与试用

另开一个 **Windows PowerShell** 窗口，运行下列命令并保留窗口。

```powershell
ssh -o ExitOnForwardFailure=yes -N -L 127.0.0.1:18752:127.0.0.1:18752 -L 127.0.0.1:18751:127.0.0.1:18751 ubuntu@服务器公网IP
```

在 **Windows** 打开 http://127.0.0.1:18752/ ，使用原来的 admin.txt 口令。浏览器请按这个地址访问，管理服务校验 Host。可在该页发码、查看激活和作废。此时本机游戏仍可用原有 http://127.0.0.1:18751/v1/check 测试。关闭隧道会断开测试连接。其他玩家需要下一步的公网地址。

## 5. 正式提供 HTTPS

域名解析生效后，在 **Ubuntu** 上执行，替换示例域名。

```bash
cd ~/zm5-deploy/zm5-license
sudo bash install.sh license.example.com
```

新服务器会安装 Caddy，申请并续期证书，只代理 POST /v1/check。已有其他 Caddy 站点时，脚本拒绝覆盖。此时可把 Caddyfile.template 的 LICENSE_DOMAIN 换成真实域名，手动合并到原有配置并验证、重载。若已有 Nginx 等代理占用端口，可沿用现有 HTTPS 代理，仅转发 POST /v1/check 到 http://127.0.0.1:18751，关闭该路径缓存和请求体日志，不代理管理端口。

确认 HTTPS 校验正常后，将玩家包 `Server\license-server.txt` 唯一一行改为 `https://你的真实域名/v1/check`，重启游戏。对外发放前在另一台电脑检查激活、重启、作废、补发及管理记录。以后管理只需转发 18752。玩家无需 SSH 或管理员口令。

## 6. 故障及备份

```bash
sudo systemctl status zm5-license --no-pager
sudo journalctl -u zm5-license -n 50 --no-pager
sudo journalctl -u caddy -n 50 --no-pager
```

如果本机回环检测正常但服务器无法回访自身公网地址，在另一台电脑检查 DNS、证书和访问情况。授权服务每分钟复查，停服超过 3 分钟会中断正在运行的游戏服务，请安排维护窗口。先停服再对整个数据目录做加密备份，备份完成后及时启动服务。恢复旧库可能重新启用已作废的码。
