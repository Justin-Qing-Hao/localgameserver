# Ubuntu 24.04 云授权服务

适用于 Ubuntu 24.04 LTS 的 amd64 和 arm64。云端只运行授权服务。游戏、玩家存档和充值仍在玩家 Windows 电脑。迁移保留原密钥、管理口令和已签发记录，不要运行 `--init`。

## 已有云端授权服务，升级删除功能

已经能在云端发码时，按本节操作即可。无需重传 import、改安全组、申请证书或更新玩家客户端。首次安装请跳到第 1 节。

1. 在阿里云文件管理中，把本次生成的 `zm5-license-ubuntu24.tar.gz` 上传到 `/root/zmxy5/`，替换同名旧压缩包。不需要修改已解压的旧目录。确认新压缩包的 SHA256 和本地发布值相同。
2. 在 Ubuntu 的 root 终端执行下列命令。用新目录解压，避免新旧文件混在一起。更新会短暂重启授权服务，建议在低峰期操作。

```bash
cd /root/zmxy5 &&
sha256sum zm5-license-ubuntu24.tar.gz
```

```bash
cd /root/zmxy5 &&
dir=$(mktemp -d /root/zmxy5/update.XXXXXXXX) &&
tar -xzf zm5-license-ubuntu24.tar.gz -C "$dir" &&
bash "$dir/zm5-license/upgrade.sh"
```

3. 脚本核对安装目录和依赖、备份旧程序及 SQLite 数据库，再替换授权主程序。只在后台页面和本机验证接口都通过检查后报告成功。备份目录为 `/root/zm5-license-before-update.随机后缀`，只限管理员访问。另行保管既有私钥及口令的加密备份。若启动检查失败，脚本尝试恢复旧程序，不覆盖数据库。不要直接还原旧数据库，以免已作废或删除的码重新有效。可用 `journalctl -u zm5-license -n 50 --no-pager` 查看错误。
4. 在 Windows PowerShell 建立第 5 节的管理隧道，SSH 登录名按实际设置更换。浏览器访问 http://127.0.0.1:18752/ 并按 Ctrl+F5。确认清单正常、操作栏出现“删除”。可用专门的待激活测试记录验证，不要选择真实玩家做测试。

“作废”会停用旧码并保留历史。“删除”会从当前数据库永久移除指定记录，待激活、已激活和已作废记录都可删除。有效码删除后无法再次校验通过，已在线的玩家在下次正常复查时停止游戏服务。删除不影响同机补发的新码或玩家存档，历史备份不随操作删除。

## 1. 准备云服务器

- 在云控制台确认公网 IP、登录用户名和 SSH 登录方式。以下示例使用 `ubuntu` 用户，若不同请替换。首次连接时通过云控制台核对 SSH 主机指纹。自定义 SSH 端口请相应设置 ssh 的 -p 和 scp 的 -P。
- 安全组及服务器防火墙只向你的管理 IP 开放 TCP 22。对玩家提供 HTTPS 时开放 TCP 80、443。不要开放 18751 或 18752。
- 本例使用固定公网 IPv4 `114.55.28.31`，无需域名。请确认云厂商允许该节点以 IP 对外提供服务，公网 80、443 直达本机且未被其他网站占用。80 用于签发和续期，请保持开放。若 IP 改变，需要重新配置站点、证书及玩家地址。
- 服务器需能访问 Ubuntu 软件源、PyPI 和 Let's Encrypt。脚本会安装 .NET 8 运行库、SQLite、Nginx 和独立 Python 环境中的 Certbot 5.4 以上版本。缺包时检查 Ubuntu 24.04 的 main 和 universe 源。

## 2. 从自己电脑上传

在桌面「游戏授权管理」中运行「停止授权服务.cmd」，确认停止后再迁移。先把 `%LOCALAPPDATA%\ZM5-LicenseAuthority` 完整加密备份。请勿上传到网盘公开链接或发给玩家。以下命令在 **Windows PowerShell** 执行，替换第一行，并逐行确认无错误。若 SSH 必须用密钥，请先在本机 SSH 配置中设置 IdentityFile。

```powershell
$server = "ubuntu@114.55.28.31"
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
ssh -o ExitOnForwardFailure=yes -N -L 127.0.0.1:18752:127.0.0.1:18752 -L 127.0.0.1:18751:127.0.0.1:18751 ubuntu@114.55.28.31
```

在 **Windows** 打开 http://127.0.0.1:18752/ ，使用原来的 admin.txt 口令。浏览器请按这个地址访问，管理服务校验 Host。可在该页发码、查看激活和作废。此时本机游戏仍可用原有 http://127.0.0.1:18751/v1/check 测试。关闭隧道会断开测试连接。其他玩家需要下一步的公网地址。

## 5. 使用公网 IP 提供 HTTPS

完成前面的迁移后，在 **Ubuntu** 终端执行以下命令。此时不再传迁移目录。按 Certbot 提示完成注册和条款确认。

```bash
cd ~/zm5-deploy/zm5-license
sudo bash install.sh 114.55.28.31
```

Nginx 在 80 提供证书验证文件，在 443 仅转发 `POST /v1/check`。IP 证书有效期约 160 小时，`zm5-cert-renew.timer` 每天检查两次，换证后自动重载 Nginx。[证书和工具说明](https://letsencrypt.org/2026/03/11/shorter-certs-certbot/)。如果已有网站，先检查默认 HTTPS 站点及证书兼容性，脚本不会接管已被占用的端口。不要将管理端口加入代理。

看到“本机 HTTPS 校验正常”后，在 **Windows PowerShell** 从外网测试一次。该请求使用虚构的凭据，应收到拒绝结果及签名。直接在浏览器打开接口会返回 405。

```powershell
$body = @{ machine = ('0' * 32); proof = ('0' * 64); nonce = ('1' * 32) } | ConvertTo-Json
$result = Invoke-RestMethod -Method Post -Uri 'https://114.55.28.31/v1/check' -ContentType 'application/json' -Body $body -TimeoutSec 10 -ErrorAction Stop
if ($result.status -ne 'denied' -or !$result.signature) { throw '校验响应异常，先不要切换' }
'已收到带签名的拒绝响应，可以测试游戏'
```

外网验证通过后，已装 V1.0.51 或 V1.0.52 的游戏可直接安装 `更新包V1.0.53.zip`，运行「一键更新.cmd」后重新启动。新版已内置云端目标，忽略外部地址配置并在启动时清理旧版默认文件。不要分发旧版地址包、更新备份或管理文档。更换 IP 或域名需修改 `GameLicense.CloudEndpoint` 并重新构建玩家服务端。对外发放前在另一台电脑检查激活、重启、作废、补发及管理记录。玩家无需 SSH 或管理员口令。以后管理只需运行以下命令并在浏览器访问 http://127.0.0.1:18752/ 。

```powershell
ssh -o ExitOnForwardFailure=yes -N -L 127.0.0.1:18752:127.0.0.1:18752 ubuntu@114.55.28.31
```

可选的域名方案适用于另一台空白服务器。将域名 A 记录指向公网 IP 后，第 5 步改用 `sudo bash install.sh 真实域名` 安装 Caddy，玩家地址也换成域名。不要同时在相同端口部署 Caddy 与 Nginx。

## 6. 故障及备份

```bash
sudo systemctl status zm5-license --no-pager
sudo journalctl -u zm5-license -n 50 --no-pager
sudo nginx -t
sudo systemctl list-timers zm5-cert-renew.timer
sudo journalctl -u zm5-cert-renew.service -n 50 --no-pager
sudo openssl x509 -in /etc/zm5-acme/live/zm5-114.55.28.31/fullchain.pem -noout -dates -ext subjectAltName
```

申请失败先查安全组、防火墙、服务器时间和 `/var/log/zm5-acme`。修复后重跑第 5 步即可。可在首次部署成功后执行以下模拟续期，检查公网验证链路。平时应定期检查上面的定时器日志和证书日期。

```bash
sudo /opt/zm5-certbot/bin/certbot renew --dry-run --config-dir /etc/zm5-acme --work-dir /var/lib/zm5-acme --logs-dir /var/log/zm5-acme --cert-name zm5-114.55.28.31 --no-random-sleep-on-renew
```

授权服务每分钟复查，停服超过 3 分钟会中断正在运行的游戏服务，请安排维护窗口。先停服再对整个数据目录做加密备份，备份完成后及时启动服务。恢复旧库可能重新启用已作废的码。
