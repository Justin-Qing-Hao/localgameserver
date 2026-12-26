#!/usr/bin/env bash
# 仅更新已按本项目 install.sh 部署的授权管理程序，保留现有密钥、数据库和网关。
set -euo pipefail
umask 077
cd -- "$(dirname -- "$0")"
fail() { echo "$*" >&2; exit 1; }
[[ $EUID == 0 && $# == 0 ]] || fail '请运行 sudo bash upgrade.sh，不要传入迁移目录。'
sha256sum -c SHA256SUMS
app=/opt/zm5-license
db=/var/lib/zm5-license/licenses.db
unit=zm5-license.service
dll=LicenseAuthority.dll
systemctl is-active --quiet "$unit" || fail '没有运行中的授权服务，先核实部署状态。首次安装请按 README.md 操作。'
[[ -f $app/$dll && ! -L $app && ! -L $app/$dll && -f $db && ! -L $db ]] ||
    fail '未找到标准安装的程序和数据库。'
[[ $(systemctl show "$unit" -p WorkingDirectory --value) == "$app" ]] ||
    fail '授权服务的运行目录不匹配。'
for tool in curl sqlite3; do command -v "$tool" >/dev/null || fail "缺少 $tool"; done
# 此次只更新嵌入管理页面的主程序集。运行依赖不同的旧安装不能只替换 DLL。
for file in app/*.deps.json app/*.runtimeconfig.json app/Microsoft*.dll app/SQLite*.dll; do
    cmp -s "$file" "$app/${file##*/}" || fail "运行依赖不同，请备份后按完整更新流程安装：$file"
done
backup=$(mktemp -d /root/zm5-license-before-update.XXXXXXXX)
echo "备份目录 $backup"
cp -p "$app/$dll" "$backup/$dll"
restore() {
    local status=$?
    trap - EXIT
    if (( status != 0 )); then
        echo "更新失败，尝试恢复原程序。保留当前数据库及备份 $backup" >&2
        systemctl stop "$unit" || true
        install -m 644 "$backup/$dll" "$app/$dll" && systemctl start "$unit" ||
            echo '自动恢复失败，请检查 journalctl -u zm5-license。' >&2
    fi
    exit "$status"
}
trap restore EXIT
systemctl stop "$unit"
sqlite3 -readonly "$db" ".backup '$backup/licenses.db'"
[[ $(sqlite3 -readonly "$backup/licenses.db" 'PRAGMA quick_check;') == ok ]] || fail '数据库备份未通过校验。'
install -m 644 "app/$dll" "$app/$dll"
systemctl start "$unit"
for attempt in {1..20}; do
    if curl --noproxy '*' -fs --max-time 2 http://127.0.0.1:18752/ | grep -q '永久删除授权' &&
        curl --noproxy '*' -fs --max-time 3 -H 'Content-Type: application/json' \
        -d '{"machine":"00000000000000000000000000000000","proof":"0000000000000000000000000000000000000000000000000000000000000000","nonce":"11111111111111111111111111111111"}' \
        http://127.0.0.1:18751/v1/check | grep -q '"status":"denied","signature":"'; then
        echo '授权后台更新成功。请通过 SSH 隧道刷新管理页，核对原有授权记录。'
        exit 0
    fi
    sleep 1
done
fail '管理页或授权校验接口未通过检查。'
