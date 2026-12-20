$ErrorActionPreference='Stop'
$root=$PSScriptRoot
if((Split-Path $root -Leaf) -eq 'Server' -and (Test-Path "$root\..\air_app")){
    $root=Split-Path $root -Parent
}
Add-Type -AssemblyName System.IO.Compression.FileSystem
function Get-UpdateDigest($file) {
    $hash=[Security.Cryptography.SHA256]::Create()
    $stream=[IO.File]::OpenRead($file)
    try { [BitConverter]::ToString($hash.ComputeHash($stream)) }
    finally { $stream.Dispose(); $hash.Dispose() }
}
function Get-GameProcesses {
    Get-Process | Where-Object {
        $_.Id -ne $PID -and $_.Path -and
        ($_.Path.StartsWith("$root\air_app\",[StringComparison]::OrdinalIgnoreCase) -or
         $_.Path.StartsWith("$root\Server\",[StringComparison]::OrdinalIgnoreCase))
    }
}
function Check-Location($part) {
    $current=$root
    foreach($segment in $part.Split('\')){
        if($segment -match '[<>:"|?*]|[ .]$|^(con|prn|aux|nul|com\d|lpt\d)(\.|$)' -or !$segment){throw "无效路径 $part"}
        $current=Join-Path $current $segment
        if((Test-Path -LiteralPath $current) -and ((Get-Item -LiteralPath $current -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)){throw "跳过链接失败，停止更新 $part"}
    }
}
function Update-LocalGame {
    $packages=Get-ChildItem -LiteralPath $root -File -Filter '*.zip' | ForEach-Object {
        if($_.BaseName -match '更新包[ _-]*v?\s*(\d+(?:\.\d+){1,3})$'){
            [pscustomobject]@{Version=[version]$Matches[1];File=$_}
        }
    }
    $packages=@($packages | Sort-Object Version,{$_.File.LastWriteTime})
    if(!$packages.Count){throw '未找到更新包，请将更新包V1.0.0.zip 这类文件放在脚本旁。'}
    Check-Location '更新包归档'
    $archive=Join-Path $root '更新包归档'
    [void][IO.Directory]::CreateDirectory($archive)
    $work=Join-Path $root ('更新备份-'+(Get-Date -Format yyyyMMdd-HHmmss)+'-'+[guid]::NewGuid().ToString('N').Substring(0,6))
    $plans=@()
    foreach($pkg in $packages){
    Write-Host "正在检查 $($pkg.File.Name)"
    $plan=@{}
    $stage="$work\待更新\$($plans.Count)"
    $zip=[IO.Compression.ZipFile]::OpenRead($pkg.File.FullName)
    try {
        foreach($entry in $zip.Entries){
            $name=$entry.FullName.Replace('/','\')
            if(!$entry.Name -or $name -notmatch '^(?:[^\\]+\\)?((?:air_app|config|Server)\\.+)$'){continue}
            $part=$Matches[1]
            if($part -match '^Server\\data(\\|$)|(^|\\)savegame\.json$'){continue}
            Check-Location $part
            if($plan.ContainsKey($part)){throw "包内路径重复 $part"}
            $dest=Join-Path $root $part
            if(Test-Path -LiteralPath $dest -PathType Container){throw "目标为目录 $part"}
            $tmp=Join-Path $stage $part
            [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($tmp))
            [IO.Compression.ZipFileExtensions]::ExtractToFile($entry,$tmp)
            $plan[$part]=Get-UpdateDigest $tmp
        }
    } finally {$zip.Dispose()}
    if(!$plan.Count){throw '压缩包内没有可更新的文件。'}
    $plans += [pscustomobject]@{Files=$plan;Stage=$stage;Name=$pkg.File.Name}
    }
    Write-Host '正在关闭本目录的游戏客户端和后台服务…'
    foreach($group in 'air_app','Server'){
        foreach($proc in @(Get-GameProcesses)){
            if(!$proc.Path.StartsWith("$root\$group\",[StringComparison]::OrdinalIgnoreCase) -or $proc.HasExited){continue}
            if($proc.CloseMainWindow()){[void]$proc.WaitForExit(8000)}
            if(!$proc.HasExited){$proc.Kill()}
            if(!$proc.WaitForExit(10000)){throw "无法关闭 $($proc.Name)"}
        }
    }
    if(Get-GameProcesses){throw '检测到游戏进程仍在运行，更新已停止。'}
    $done=New-Object System.Collections.Stack
    $seen=@{}
    try {
        foreach($step in $plans){
        Write-Host "正在安装 $($step.Name)"
        $plan=$step.Files
        foreach($part in $plan.Keys){
            $old="$work\原文件\$part"
            $tmp="$($step.Stage)\$part"
            $dest="$root\$part"
            if($seen.ContainsKey($part)){
                [IO.File]::Replace($tmp,$dest,"$tmp.previous")
            } elseif([IO.File]::Exists($dest)){
                [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($old))
                [IO.File]::Replace($tmp,$dest,$old)
            } else {
                [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($dest))
                [IO.File]::Move($tmp,$dest)
            }
            if(!$seen.ContainsKey($part)){$done.Push($part);$seen[$part]=$true}
            if((Get-UpdateDigest $dest) -ne $plan[$part]){throw "校验失败 $part"}
        }
        }
    } catch {
        Write-Host "更新失败，正在回退。备份位置 $work"
        foreach($part in $done){
            $old="$work\原文件\$part"
            if([IO.File]::Exists($old)){[IO.File]::Copy($old,"$root\$part",$true)}
            else{[IO.File]::Move("$root\$part","$work\待更新\$([guid]::NewGuid()).rollback")}
        }
        throw
    }
    # 所有替换都已校验，清理失败时不回滚刚完成的更新。
    foreach($candidate in $packages){
        try {
            $file=Get-Item -LiteralPath $candidate.File.FullName
            if($file.DirectoryName -eq $root -and $file.LastWriteTimeUtc -eq $candidate.File.LastWriteTimeUtc -and
               $file.Length -eq $candidate.File.Length -and !($file.Attributes -band [IO.FileAttributes]::ReparsePoint)){
                $to=Join-Path $archive $file.Name
                if(Test-Path -LiteralPath $to){$to=Join-Path $archive ("$([guid]::NewGuid())-"+$file.Name)}
                Move-Item -LiteralPath $file.FullName -Destination $to
            }
        } catch { Write-Warning "更新包归档失败：$_" }
    }
    foreach($backup in Get-ChildItem -LiteralPath $root -Directory -Filter '更新备份-*'){
        if($backup.FullName -eq $work -or $backup.Name -notmatch '^更新备份-\d{8}-\d{6}-[a-f0-9]{6}$'){continue}
        try {
            if($backup.Parent.FullName -ne $root -or ($backup.Attributes -band [IO.FileAttributes]::ReparsePoint)){continue}
            $target=(Resolve-Path -LiteralPath $backup.FullName).ProviderPath
            if($target -ne $backup.FullName -or !(Test-Path -LiteralPath "$target\待更新" -PathType Container)){continue}
            $children=Get-ChildItem -LiteralPath $target -Force
            if($children | Where-Object { $_.Name -notin '原文件','待更新' }){continue}
            if(Get-ChildItem -LiteralPath $target -Force -Recurse | Where-Object { $_.Attributes -band [IO.FileAttributes]::ReparsePoint }){continue}
            Remove-Item -LiteralPath $target -Recurse -Force
        } catch { Write-Warning "旧备份清理失败：$_" }
    }
    Write-Host "更新完成，共 $($plans.Count) 个版本，$($seen.Count) 个文件。备份位置 $work"
}
$mutex=New-Object System.Threading.Mutex($false,'Local\Zm5GameRestart')
if(!$mutex.WaitOne(0)){throw '正在启动或更新游戏，请稍后再试。'}
try { Update-LocalGame } finally { $mutex.ReleaseMutex(); $mutex.Dispose() }
