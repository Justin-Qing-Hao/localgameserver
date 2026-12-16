@echo off
cd /d "%~dp0"
start "" http://127.0.0.1:17865/
node tools\MallEditor\editor.cjs
pause
