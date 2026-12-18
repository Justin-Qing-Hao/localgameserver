@echo off
setlocal
pushd "%~dp0" || exit /b 1
powershell.exe -NoLogo -NoProfile -NonInteractive -Command ^
 "$ErrorActionPreference='Stop'; $mutex=New-Object System.Threading.Mutex($false,'Local\Zm5GameRestart'); if(!$mutex.WaitOne(0)){exit 0}; try {" ^
 "$server=(Get-Item -LiteralPath '.\Server\LocalGameServer.exe').FullName;" ^
 "$client=(Get-Item -LiteralPath '.\air_app\zmxy_online.exe').FullName;" ^
 "$servers=@(Get-Process -Name LocalGameServer -ErrorAction SilentlyContinue);" ^
 "foreach($s in $servers){if($s.Path -ne $server){throw 'Another game server is running from a different folder.'}};" ^
 "foreach($game in (Get-Process -Name zmxy_online -ErrorAction SilentlyContinue | Where-Object Path -eq $client)){" ^
 "if(!$game.HasExited){[void]$game.CloseMainWindow(); if(!$game.WaitForExit(15000)){throw 'Close the game window and try again.'}}};" ^
 "foreach($s in $servers){if(!$s.HasExited){if(!$s.CloseMainWindow()){Stop-Process -InputObject $s}; if(!$s.WaitForExit(10000)){throw 'The old server is still running.'}}};" ^
 "$newServer=Start-Process -FilePath $server -WorkingDirectory (Split-Path $server) -WindowStyle Hidden -PassThru;" ^
 "$deadline=(Get-Date).AddSeconds(45); $ready=$false;" ^
 "while((Get-Date) -lt $deadline){if($newServer.HasExited){throw 'Server stopped. Check Server\data\diagnostics.log'};" ^
 "try{$page=Invoke-WebRequest -UseBasicParsing -Uri 'http://127.0.0.1:8000/index.html' -TimeoutSec 2; if($page.StatusCode -eq 200){$ready=$true;break}}catch{}; Start-Sleep -Milliseconds 400};" ^
 "if(!$ready -or $newServer.HasExited){throw 'Game server unavailable.'};" ^
 "Start-Process -FilePath $client -WorkingDirectory (Split-Path $client)" ^
 "} catch {Write-Host $_.Exception.Message; exit 1} finally {$mutex.ReleaseMutex(); $mutex.Dispose()}"
set "rc=%errorlevel%"
popd
if not "%rc%"=="0" pause
exit /b %rc%
