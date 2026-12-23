@echo off
setlocal
pushd "%~dp0" || exit /b 1
powershell.exe -NoLogo -NoProfile -NonInteractive -Command ^
 "$ErrorActionPreference='Stop'; $exe=(Get-Item -LiteralPath '.\LicenseAuthority.exe').FullName;" ^
 "$running=Get-Process -Name LicenseAuthority -ErrorAction SilentlyContinue | Where-Object Path -eq $exe;" ^
 "if(!$running){$running=Start-Process -FilePath $exe -WorkingDirectory (Split-Path $exe) -WindowStyle Hidden -PassThru};" ^
 "for($i=0;$i -lt 40;$i++){if($running.HasExited){throw 'Start failed. Check .NET 8, admin data and ports 18751/18752.'};" ^
 "try{if((Invoke-WebRequest -UseBasicParsing -TimeoutSec 2 -Uri 'http://127.0.0.1:18752/').StatusCode -eq 200){exit 0}}catch{};Start-Sleep -Milliseconds 250};exit 1"
if errorlevel 1 (pause & popd & exit /b 1)
start "" "http://127.0.0.1:18752/"
popd
