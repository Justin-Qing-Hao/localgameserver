@echo off
setlocal DisableDelayedExpansion
chcp 65001 >nul
where node.exe >nul 2>&1
if errorlevel 1 (
    echo Please install Node.js 18 or newer.
    pause
    exit /b 1
)
node.exe "%~dp0unpack-har.cjs" --game %*
set "rc=%errorlevel%"
if not defined HAR_NO_PAUSE pause
exit /b %rc%
