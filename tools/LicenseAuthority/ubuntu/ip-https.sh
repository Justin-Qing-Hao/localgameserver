#!/usr/bin/env bash
# 由 install.sh 完成本机校验后调用。适用于独立的 Ubuntu 授权服务器。
set -euo pipefail
umask 022
fail() { echo "$*" >&2; exit 1; }
[[ $EUID == 0 && $# == 1 ]] || fail '请通过 sudo bash install.sh 公网IPv4 安装。'
ip=$1
python3 -c 'import ipaddress,sys
ip=ipaddress.IPv4Address(sys.argv[1])
sys.exit(0 if ip.is_global and not ip.is_multicast else 1)' "$ip" 2>/dev/null ||
    fail '请输入公网 IPv4 地址。'

site=/etc/nginx/conf.d/zm5-license.conf
marker="# ZM5 license gateway $ip"
bot=/opt/zm5-certbot/bin/certbot
root=/var/www/zm5-acme
config=/etc/zm5-acme
work=/var/lib/zm5-acme
logs=/var/log/zm5-acme
name=zm5-$ip
live=$config/live/$name
unit=/etc/systemd/system/zm5-cert-renew
if [[ -e $site ]]; then
    grep -Fxq "$marker" "$site" || fail '已有其他站点或公网 IP 已改变，请先检查 Nginx 配置。'
else
    # IP 访问通常没有 SNI，必须能使用 443 默认站点。
    listeners=$(ss -Hlt 'sport = :80 or sport = :443')
    [[ -z $listeners ]] || fail '80 或 443 已被占用，未改动原站点。请在专用服务器上部署或手动合并代理配置。'
fi
export DEBIAN_FRONTEND=noninteractive
apt-get install -y nginx python3-venv
python3 -m venv /opt/zm5-certbot
/opt/zm5-certbot/bin/python -m pip install --upgrade 'certbot>=5.4,<6'
install -d -m 755 "$root/.well-known/acme-challenge"
install -d -m 700 "$config" "$work" "$logs"
tmp=$(mktemp -d)
trap 'rm -f -- "$tmp/http" "$tmp/full" "$tmp/previous"; rmdir -- "$tmp"' EXIT

apply_site() {
    if [[ -e $site ]]; then cp -p "$site" "$tmp/previous"; fi
    install -m 644 "$1" "$site"
    if nginx -t && systemctl enable --now nginx && systemctl reload nginx; then return; fi
    if [[ -e $tmp/previous ]]; then
        cp -p "$tmp/previous" "$site"
    else
        rm -f -- "$site"
    fi
    fail 'Nginx 配置未生效，已还原原配置文件。'
}
cat > "$tmp/http" <<EOF
$marker
server {
    listen 80;
    server_name $ip;
    location ^~ /.well-known/acme-challenge/ {
        root $root;
        try_files \$uri =404;
    }
    location / { return 404; }
}
EOF
# 重跑安装器时保留已上线的 HTTPS 站点。
if [[ ! -e $site || ! -s $live/fullchain.pem || ! -s $live/privkey.pem ]]; then
    apply_site "$tmp/http"
else
    nginx -t && systemctl enable --now nginx || fail '请先检查原 Nginx 站点。'
fi

echo '请按 Certbot 提示注册并阅读服务条款。验证要求公网 TCP 80 可达。'
"$bot" certonly --config-dir "$config" --work-dir "$work" --logs-dir "$logs" \
    --cert-name "$name" --keep-until-expiring --preferred-profile shortlived \
    --webroot --webroot-path "$root" --ip-address "$ip" ||
    fail 'IP 证书申请失败。检查公网 80 和 /var/log/zm5-acme，修复后省略迁移目录重试。'
openssl verify -verify_ip "$ip" -untrusted "$live/chain.pem" "$live/cert.pem"
cat "$tmp/http" > "$tmp/full"
cat >> "$tmp/full" <<EOF
limit_req_zone \$binary_remote_addr zone=zm5_verify:1m rate=10r/s;
server {
    listen 443 ssl default_server;
    server_name $ip;
    ssl_certificate $live/fullchain.pem;
    ssl_certificate_key $live/privkey.pem;
    ssl_protocols TLSv1.2 TLSv1.3;
    location = /v1/check {
        if (\$request_method != POST) { return 405; }
        limit_req zone=zm5_verify burst=30 nodelay;
        client_max_body_size 2k;
        access_log off;
        proxy_cache off;
        proxy_pass http://127.0.0.1:18751/v1/check;
    }
    location / { return 404; }
}
EOF
apply_site "$tmp/full"

# 短期证书约 160 小时。仅在成功换证后检查配置并重载。
cat > "$unit.service" <<EOF
[Unit]
Description=Renew ZM5 public IP certificate
After=network-online.target nginx.service
Wants=network-online.target nginx.service

[Service]
Type=oneshot
ExecStart=$bot renew --config-dir $config --work-dir $work --logs-dir $logs --cert-name $name --quiet --no-random-sleep-on-renew --deploy-hook "/usr/sbin/nginx -t && /usr/bin/systemctl reload nginx"
EOF
cat > "$unit.timer" <<'EOF'
[Unit]
Description=Check ZM5 certificate twice a day

[Timer]
OnCalendar=*-*-* 00,12:00:00
RandomizedDelaySec=30min
Persistent=true

[Install]
WantedBy=timers.target
EOF
systemctl daemon-reload
systemctl enable --now zm5-cert-renew.timer
systemctl is-active --quiet zm5-cert-renew.timer || fail '证书续期定时器未启动。'

# 绕开云网关对公网 IP 回环的限制，同时保留证书链与 IP 校验。
url="https://$ip/v1/check"
for i in {1..5}; do
    if curl --noproxy '*' --connect-to "$ip:443:127.0.0.1:443" -fsS --max-time 8 \
        -H 'Content-Type: application/json' \
        -d '{"machine":"00000000000000000000000000000000","proof":"0000000000000000000000000000000000000000000000000000000000000000","nonce":"11111111111111111111111111111111"}' "$url" |
        grep -q '"status":"denied","signature":"'; then
        echo "本机 HTTPS 校验正常，自动续期已启用。请在外网验证 $url 后再分发。"
        exit 0
    fi
    sleep 1
done
fail '本机 HTTPS 检测未通过，请检查 Nginx 和证书，暂勿切换玩家地址。'
