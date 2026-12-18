@echo off
cd /d "%~dp0"
where node >nul 2>&1 || (echo Please install Node.js 18 or newer. & pause & exit /b 1)
set "EDITOR_JS=tools\MallEditor\editor.cjs"
if exist "Server\MallEditor\editor.cjs" set "EDITOR_JS=Server\MallEditor\editor.cjs"
if exist "editor.cjs" set "EDITOR_JS=editor.cjs"
node "%EDITOR_JS%" --open
pause
