#!/usr/bin/env python3
"""将介绍页加入已有 ZM5 Nginx 站点。仅更换网站的两个受管配置块。"""
import hashlib
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
import time

BASE = Path(__file__).resolve().parent
SITE = Path('/etc/nginx/conf.d/zm5-license.conf')
WEB = Path('/var/www/zm5-intro')
IP = '114.55.28.31'
BEGIN = '    # BEGIN ZM5 INTRO'
END = '    # END ZM5 INTRO'


def check(condition, message):
    if not condition:
        raise ValueError(message)


def run(*cmd):
    subprocess.run(cmd, check=True, timeout=25)


def patch(original, release):
    check(original.startswith('# ZM5 license gateway ' + IP + '\n'),
          '未找到此 IP 的标准授权站点，未修改配置。请核对部署说明。')
    check(original.count(BEGIN) == original.count(END) in (0, 2), '网站配置标记异常，请检查原文件。')
    text = re.sub(r'(?ms)^' + BEGIN + r'\n.*?^' + END + r'\n', '', original)
    check(BEGIN not in text and END not in text, '无法识别网站配置。')
    check(text.count('    location = /v1/check {') == 1 and
          text.count('    location ^~ /.well-known/acme-challenge/ {') == 1 and
          'listen 443 ssl default_server;' in text and 'listen 80;' in text,
          '未识别现有校验或续期配置。')
    if not release:
        return text
    check(not re.search(r'location\s+(?:=\s+)?/(?:\s*\{|journey/)', text.replace('    location / { return 404; }', '')),
          '首页或资源路径已被其他网站使用，请手动合并。')
    redirect = f'    location = / {{ return 302 https://{IP}/; }}'
    headers = """        add_header X-Content-Type-Options nosniff always;
        add_header Referrer-Policy no-referrer always;
        add_header Content-Security-Policy "default-src 'self'; connect-src 'none'; object-src 'none'; base-uri 'none'; frame-ancestors 'none'; form-action 'none'" always;"""
    page = f"""    location = / {{
        root {release};
        try_files /index.html =404;
        default_type text/html;
        charset utf-8;
        add_header Cache-Control "no-cache";
{headers}
    }}
    location ^~ /journey/ {{
        root {release};
        try_files $uri =404;
        autoindex off;
        expires 5m;
{headers}
    }}"""
    for anchor, block in [('    location ^~ /.well-known/acme-challenge/ {', redirect),
                          ('    location = /v1/check {', page)]:
        text = text.replace(anchor, f'{BEGIN}\n{block}\n{END}\n{anchor}', 1)
    return text


def verify_bundle():
    files = {}
    for line in (BASE/'SHA256SUMS').read_text(encoding='utf8').splitlines():
        digest, name = line.split('  ', 1)
        check(re.fullmatch(r'public/(index\.html|journey/[\w-]+\.(css|js|png|svg|webp))', name),
              '包内路径异常')
        path = BASE/name
        check(not path.is_symlink() and path.is_file() and
              hashlib.sha256(path.read_bytes()).hexdigest() == digest, '校验失败 ' + name)
        files[name[7:]] = path
    check({'index.html','journey/site.js','journey/site.css','journey/battle.webp'} <= files.keys(),
          '缺少网站文件。')
    return files


def write_config(content):
    with tempfile.NamedTemporaryFile('w', encoding='utf8', dir=SITE.parent, delete=False) as f:
        f.write(content)
        os.fchmod(f.fileno(), SITE.stat().st_mode & 0o777)
    os.replace(f.name, SITE)


def probe(files):
    prefix = ['curl', '--noproxy', '*', '--connect-to', f'{IP}:443:127.0.0.1:443',
              '--max-time', '5', '-fsS']
    for i in range(5):
        try:
            for name in ['index.html','journey/site.js','journey/site.css','journey/battle.webp']:
                url = f'https://{IP}/' + ('' if name == 'index.html' else name)
                got = subprocess.check_output([*prefix, url])
                check(got == files[name].read_bytes(), '站点内容尚未更新')
            return
        except (subprocess.CalledProcessError, ValueError):
            if i == 4:
                raise
            time.sleep(1)


def main():
    check(sys.argv[1:] in ([],['--remove'],['--check']), '用法：python3 deploy.py [--check 或 --remove]')
    remove = '--remove' in sys.argv
    files = {} if remove else verify_bundle()
    if '--check' in sys.argv:
        print(f'网站文件校验通过，共 {len(files)} 个文件。')
        return
    check(os.geteuid() == 0, '请使用 sudo python3 deploy.py')
    check(SITE.is_file() and not SITE.is_symlink(), '找不到标准授权站点 ' + str(SITE))
    old = SITE.read_text(encoding='utf8')
    patch(old, None if remove else WEB/'check')
    run('nginx', '-t')
    run('systemctl', 'is-active', '--quiet', 'nginx')
    release = None
    if not remove:
        check(not WEB.is_symlink(), '网站根目录不能是链接。')
        WEB.mkdir(mode=0o755, exist_ok=True)
        release = Path(tempfile.mkdtemp(prefix='site-', dir=WEB))
        (release/'journey').mkdir()
        for name, source in files.items():
            shutil.copyfile(source, release/name)
            (release/name).chmod(0o644)
        (release/'journey').chmod(0o755)
        release.chmod(0o755)
    new = patch(old, release)
    if new == old:
        print('首页已下线。')
        return
    backup = Path(tempfile.mkdtemp(prefix='zm5-nginx-', dir='/root'))
    shutil.copy2(SITE, backup/SITE.name)
    print('原配置备份', backup/SITE.name, flush=True)
    check(old == SITE.read_text(encoding='utf8'), '检测到其他配置修改，请重新执行。')
    try:
        write_config(new)
        run('nginx','-t')
        run('systemctl','reload','nginx')
        if not remove:
            probe(files)
    except BaseException:
        print('未通过部署检查，正在还原站点配置。', file=sys.stderr)
        write_config(old)
        run('nginx','-t')
        run('systemctl','reload','nginx')
        raise
    print('介绍页已下线，保留授权服务。' if remove else
          f'本机 HTTPS 页面与资源校验通过。请从外网访问 https://{IP}/')


if __name__ == '__main__':
    try:
        main()
    except (ValueError, OSError, subprocess.SubprocessError) as exc:
        sys.exit('部署中止：' + str(exc))
