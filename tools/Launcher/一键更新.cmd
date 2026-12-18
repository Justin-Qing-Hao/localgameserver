@echo off
setlocal
powershell.exe -NoLogo -NoProfile -ExecutionPolicy RemoteSigned -File "%~dp0UpdateGame.ps1"
set "rc=%errorlevel%"
pause
exit /b %rc%
