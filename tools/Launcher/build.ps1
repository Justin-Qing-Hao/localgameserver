$ErrorActionPreference = 'Stop'
$root = (Resolve-Path "$PSScriptRoot/../..").Path
$out = "$root\bin\x64\Release\GameLauncher.exe"
& "$env:windir/Microsoft.NET/Framework64/v4.0.30319/csc.exe" /nologo /target:winexe /platform:x64 /codepage:65001 /optimize+ /reference:System.Windows.Forms.dll "/out:$out" "$root\tools\Launcher\Program.cs"
if ($LASTEXITCODE) { throw 'Launcher build failed' }
