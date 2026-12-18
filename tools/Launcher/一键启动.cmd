@echo off
setlocal
pushd "%~dp0" || exit /b 1
if not exist "Server\LocalGameServer.exe" goto missing
if not exist "air_app\zmxy_online.exe" goto missing
tasklist /fi "IMAGENAME eq LocalGameServer.exe" /nh | findstr /i /c:"LocalGameServer.exe" >nul
if errorlevel 1 start "Game Server" /min /d "%CD%\Server" "%CD%\Server\LocalGameServer.exe"
for /l %%i in (1,1,30) do (
    curl.exe -fs --noproxy "*" --max-time 2 -o NUL http://127.0.0.1:8000/index.html
    if not errorlevel 1 goto ready
    timeout /t 1 /nobreak >nul
)
echo Server unavailable. Check .NET 8 x64 and port 8000.
goto failed
:ready
tasklist /fi "IMAGENAME eq zmxy_online.exe" /nh | findstr /i /c:"zmxy_online.exe" >nul
if errorlevel 1 start "" /d "%CD%\air_app" "%CD%\air_app\zmxy_online.exe"
popd
exit /b 0
:missing
echo Place this script next to Server and air_app.
:failed
popd
pause
exit /b 1
