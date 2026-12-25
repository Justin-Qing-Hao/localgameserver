# 造梦西游 5 单机版介绍站

本地预览请打开 `public/index.html`。这是独立的静态介绍页，无账号输入、统计脚本、外部字体或公开下载。网站不提供游戏运行服务，不需要数据库。公开页面使用本机游戏目录提供的角色和场景素材，发布前请确认有权公开展示这些素材。若是中国内地节点，请先在阿里云控制台确认该 IP 的网站接入政策与备案要求。能够使用 IP 证书不代表已经满足网站接入要求。

## 在之前的 Ubuntu 24.04 授权服务器部署

1. 确认原有公网 IP 仍为 `114.55.28.31`。原授权站点需已按本项目 IP 方案配置好 Nginx 和有效的 HTTPS 证书。安全组保留 TCP 80、443，无需新增端口。SSH 仅限管理 IP，管理端口不对公网开放。
2. 在阿里云控制台通过文件管理将本次的 `zm5-site.tar.gz` 上传到 `/root/zmxy5/`。无需上传整个游戏或授权数据。不要把压缩包、脚本、部署说明、备份或密钥放到公开目录。
3. 以 root 登录 Ubuntu。先运行以下命令，确认 Nginx 正常，最后一行显示当前包哈希。可与 Windows PowerShell 的 `Get-FileHash "$HOME\Desktop\游戏介绍站\zm5-site.tar.gz"` 比对。

```bash
cd /root/zmxy5 &&
nginx -t &&
systemctl is-active nginx &&
sha256sum zm5-site.tar.gz
```

4. 校验一致后，复制以下命令执行。以后更新网页也可以重新上传压缩包后重复执行。

```bash
cd /root/zmxy5 &&
work=$(mktemp -d /root/zmxy5/site.XXXXXXXX) &&
tar -xzf zm5-site.tar.gz -C "$work" &&
cd "$work/zm5-site" &&
pwd &&
python3 deploy.py
```

5. 记下输出中的解压路径及原配置备份路径。成功时会显示本机 HTTPS 页面与资源校验通过。用手机关闭 Wi-Fi，通过移动网络打开 https://114.55.28.31/ ，试着切换角色、放大场景和查看启动指南。最后用原有客户端正常登录一次，确认授权正常。不要忽略证书警告。

## 脚本改动范围

- 识别 `/etc/nginx/conf.d/zm5-license.conf` 内本项目的 IP 站点。只增加 HTTP 根路径跳转、HTTPS 首页和 `/journey/` 静态资源。保留原来的授权校验、管理端口隔离和证书验证规则。已存在其他首页或无法识别时会停止，请先核对配置。
- 逐一校验 73 个公开文件，发布到 `/var/www/zm5-intro/site-随机后缀/`。旧版目录保留在磁盘上，Nginx 只指向当前版本。原站点配置备份到 `/root/zm5-nginx-随机后缀/`。部署时检查配置并重载 Nginx，站点内容校验失败会尝试恢复旧配置。不会重启游戏和授权服务。
- 如果之后重新执行授权系统的 `install.sh 公网IP`，它可能重写站点。届时重新运行本页部署命令即可。常规证书续期不重写站点。
- 刚更新时，浏览器可能短时保留旧图，请按 Ctrl+F5。若本机检测通过、外网不通，检查安全组、主机防火墙及阿里云网站接入限制。若原授权站点未部署，先完成独立授权服务的公网 IP 证书步骤，切勿把管理端口当作网页端口开放。

## 下线或退回上一版

在上面第 4 步输出的 `zm5-site` 解压目录运行 `python3 deploy.py --remove`，仅移除介绍站规则，首页恢复原有行为。需要退回旧版时，在上次成功发布的解压目录重新运行 `python3 deploy.py`。不要用旧的 Nginx 备份覆盖之后的其他站点修改。

## 后续编辑

主页文案在 `public/index.html`，角色、地图和攻略在 `public/journey/site.js`，风格在 `public/journey/site.css`。从项目仓库根目录用 PowerShell 7 运行 `./tools/GameSite/Build.ps1`，重新生成部署包。修改桌面预览副本不会自动更新压缩包。
