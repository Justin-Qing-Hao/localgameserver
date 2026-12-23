@echo off
setlocal
pushd "%~dp0" || exit /b 1
powershell.exe -NoLogo -NoProfile -Command ^
 "$exe=(Get-Item -LiteralPath '.\LicenseAuthority.exe').FullName;" ^
 "Get-Process -Name LicenseAuthority -ErrorAction SilentlyContinue | Where-Object Path -eq $exe | ForEach-Object {Stop-Process -InputObject $_ -Confirm;}"
popd
