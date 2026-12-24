#!/usr/bin/env bash
set -euo pipefail
umask 022
cd -- "$(dirname -- "$0")"
fail() { echo "$*" >&2; exit 1; }
domain=${1:-}
public_ip=''
source_dir=${2:-}
app=/opt/zm5-license
data=/var/lib/zm5-license
unit=/etc/systemd/system/zm5-license.service
site=/etc/caddy/Caddyfile
[[ $EUID == 0 ]] || fail "请使用 sudo bash install.sh 运行。"
[[ $# -le 2 ]] || fail "用法：sudo bash install.sh [公网 IPv4、域名或 -] [首次迁移目录]"
[[ $domain != - ]] || domain=''
if [[ $domain =~ ^[0-9.]+$ ]]; then
    python3 -c 'import ipaddress,sys
ip=ipaddress.IPv4Address(sys.argv[1])
sys.exit(0 if ip.is_global and not ip.is_multicast else 1)' "$domain" 2>/dev/null ||
        fail "请输入公网 IPv4 地址。"
    public_ip=$domain
    domain=''
fi
if [[ -n $domain ]]; then
    [[ ${#domain} -le 253 && $domain =~ ^([a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?\.)+[a-zA-Z]{2,63}$ ]] ||
        fail "只填写域名，不加 https、路径或端口。"
    [[ $domain != *.example.com ]] || fail "请用真实域名替换示例。"
fi
. /etc/os-release
[[ $ID == ubuntu && $VERSION_ID == 24.04 ]] || fail "该脚本适用于 Ubuntu 24.04。"
case "$(dpkg --print-architecture)" in
    amd64) rid=linux-x64 ;;
    arm64) rid=linux-arm64 ;;
    *) fail "仅支持 amd64 和 arm64。" ;;
esac
sha256sum -c SHA256SUMS
[[ -f app/runtimes/$rid/native/libe_sqlite3.so ]] || fail "缺少 SQLite 库。"
[[ ! -L $data && ! -L $app ]] || fail "安装目录不能是符号链接。"
if [[ -e $unit ]] && ! grep -qxF "WorkingDirectory=$app" "$unit"; then
    fail "已有同名 systemd 服务，未覆盖。"
fi
if [[ -n $domain && -f $site ]] && ! grep -qxF '# ZM5 license gateway' "$site"; then
    fail "已有 Caddy 站点，请先不带域名安装，再按说明手动合并 Caddyfile.template。"
fi
if [[ -n $source_dir ]]; then
    [[ -d $source_dir && ! -L $source_dir ]] || fail "未找到迁移目录。"
    [[ ! -e $data || -z $(ls -A "$data") ]] || fail "云端数据已存在。更新请省略迁移目录，避免覆盖授权记录。"
    input=$source_dir
else
    input=$data
fi
for name in public.pem signing.pem admin.txt licenses.db; do
    [[ -s $input/$name && -f $input/$name && ! -L $input/$name ]] || fail "缺少有效的 $name，首次部署请按说明迁移数据。"
done
for name in licenses.db-wal licenses.db-journal; do
    [[ ! -s $input/$name ]] || fail "存在未合并的 SQLite 日志，请先正常停止源服务并确认数据库状态。"
done
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y aspnetcore-runtime-8.0 ca-certificates curl openssl sqlite3
command -v dotnet >/dev/null && [[ -x /usr/bin/dotnet ]] || fail "未找到 /usr/bin/dotnet。"
# 用现有玩家端公钥校验迁移材料。私钥与口令不会写入输出或安装包。
cmp -s <(openssl pkey -pubin -in AuthorityPublic.pem -outform DER) \
    <(openssl pkey -in "$input/signing.pem" -pubout -outform DER -passin pass:) || fail "签名私钥与玩家端不匹配。"
cmp -s <(openssl pkey -pubin -in AuthorityPublic.pem -outform DER) \
    <(openssl pkey -pubin -in "$input/public.pem" -outform DER) || fail "迁移公钥与玩家端不匹配。"
[[ $(wc -c < "$input/admin.txt") == 64 ]] && grep -Eq '^[0-9A-F]{64}$' "$input/admin.txt" || fail "管理口令格式不正确。"
[[ $(sqlite3 -readonly "$input/licenses.db" 'PRAGMA quick_check; SELECT id FROM licenses LIMIT 0;') == ok ]] || fail "授权数据库检查失败。"
if ! id -u zm5license >/dev/null 2>&1; then
    useradd --system --user-group --home-dir "$data" --shell /usr/sbin/nologin zm5license
fi
[[ $(id -u zm5license) != 0 && $(id -gn zm5license) == zm5license ]] || fail "服务账户配置错误。"
install -d -m 700 -o zm5license -g zm5license "$data"
if [[ -n $source_dir ]]; then
    for name in public.pem signing.pem admin.txt licenses.db; do
        install -o zm5license -g zm5license -m 600 "$input/$name" "$data/$name"
    done
fi
if systemctl is-active --quiet zm5-license.service; then systemctl stop zm5-license.service; fi
install -d -o root -g root -m 755 "$app" "$app/runtimes" "$app/runtimes/$rid" "$app/runtimes/$rid/native"
install -m 644 app/*.dll app/*.json "$app/"
install -m 644 "app/runtimes/$rid/native/libe_sqlite3.so" "$app/runtimes/$rid/native/"
install -m 644 zm5-license.service "$unit"
systemctl daemon-reload
systemctl enable --now zm5-license.service
for i in {1..25}; do
    if curl -fsS --max-time 2 http://127.0.0.1:18752/ >/dev/null 2>&1; then break; fi
    sleep 1
done
systemctl is-active --quiet zm5-license.service || fail "授权服务启动失败，请查看 journalctl -u zm5-license。"
curl -fsS --max-time 3 http://127.0.0.1:18752/ >/dev/null || fail "管理页面未就绪。"
check_endpoint() {
    curl -fsS --max-time 8 -H 'Content-Type: application/json' \
        -d '{"machine":"00000000000000000000000000000000","proof":"0000000000000000000000000000000000000000000000000000000000000000","nonce":"11111111111111111111111111111111"}' "$1" |
        grep -q '"status":"denied","signature":"'
}
check_endpoint http://127.0.0.1:18751/v1/check || fail "本机校验接口未就绪。"
echo "授权服务已启用，管理页面仅允许本机访问。"
if [[ -n $public_ip ]]; then
    bash ./ip-https.sh "$public_ip"
    exit 0
fi
if [[ -z $domain ]]; then
    echo "可通过 SSH 隧道测试，本次未改动公网 HTTPS 配置。"
    exit 0
fi
apt-get install -y caddy
candidate=$(mktemp)
trap 'rm -f -- "$candidate"' EXIT
sed "s/LICENSE_DOMAIN/$domain/g" Caddyfile.template > "$candidate"
caddy validate --config "$candidate" --adapter caddyfile
if [[ -f $site && ! -e $site.zm5-original ]]; then cp -p "$site" "$site.zm5-original"; fi
install -m 644 "$candidate" "$site"
systemctl enable --now caddy
systemctl reload caddy
url="https://$domain/v1/check"
for i in {1..12}; do
    if check_endpoint "$url" 2>/dev/null; then
        echo "HTTPS 校验正常。玩家 Server/license-server.txt 填写 $url"
        exit 0
    fi
    sleep 5
done
fail "本机授权正常，公网 HTTPS 尚未通过。检查域名、80/443 和 journalctl -u caddy，确认后再分发。"
