@echo off
cd /d "%~dp0"
where node >nul 2>&1 || (echo Please install Node.js 18 or newer. & pause & exit /b 1)
node tools\MallEditor\editor.cjs --open
pause
