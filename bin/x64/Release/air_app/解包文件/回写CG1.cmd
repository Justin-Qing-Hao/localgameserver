@echo off
setlocal DisableDelayedExpansion
chcp 65001 >nul
where node.exe >nul 2>&1
if errorlevel 1 (
    echo 请先安装 Node.js 18 或以上版本。
    pause
    exit /b 1
)
node.exe "%~dp0pack-cg1.cjs" --interactive %*
set "rc=%errorlevel%"
if not defined CG1_NO_PAUSE pause
exit /b %rc%
