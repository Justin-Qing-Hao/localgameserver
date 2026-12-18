@echo off
setlocal
cd /d "%~dp0" || exit /b 1
set "MALL_GAME_ROOT=%CD%"
if not exist "air_app\game.swf" if exist "..\..\air_app\game.swf" for %%G in ("..\..") do set "MALL_GAME_ROOT=%%~fG"
if not exist "%MALL_GAME_ROOT%\air_app\game.swf" if exist "bin\x64\Release\air_app\game.swf" set "MALL_GAME_ROOT=%CD%\bin\x64\Release"
set "EDITOR_JS=%MALL_GAME_ROOT%\Server\MallEditor\editor.cjs"
if exist "tools\MallEditor\editor.cjs" set "EDITOR_JS=%CD%\tools\MallEditor\editor.cjs"
if exist "editor.cjs" set "EDITOR_JS=%CD%\editor.cjs"
if not exist "%EDITOR_JS%" (echo Missing Server\MallEditor\editor.cjs & pause & exit /b 1)
where node >nul 2>&1 || (echo Please install Node.js 18 or newer. & pause & exit /b 1)
node "%EDITOR_JS%" --open
pause
