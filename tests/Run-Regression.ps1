#requires -Version 7.2
<#
.SYNOPSIS
从源码构建服务端和测试程序，逐组执行回归，失败时保留日志和非零退出码。
.EXAMPLE
pwsh -File tests/Run-Regression.ps1 -Quick
.EXAMPLE
pwsh -File tests/Run-Regression.ps1 -Group power,bag,network
#>
[CmdletBinding()]
param(
    [switch] $Quick,
    [string[]] $Group,
    [string] $ClientRoot = (Join-Path $PSScriptRoot '../bin/x64/Release/air_app'),
    [string] $SavePath,
    [ValidateRange(1, 3600)] [int] $TimeoutSeconds = 180
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$root = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path
$report = Join-Path $root ('_analysis/regression/' + (Get-Date -Format 'yyyyMMdd-HHmmss-fff') + '-' + $PID)
[void](New-Item -ItemType Directory -Path $report)
$results = [Collections.Generic.List[object]]::new()
$started = Get-Date
$problem = $null

# 使用参数列表传递中文和含空格路径。每次只启动一个测试进程，避免跨组共享静态状态。
function Invoke-RegressionProcess {
    param([string]$Name, [string[]]$Arguments, [int]$Limit = $TimeoutSeconds)
    $watch = [Diagnostics.Stopwatch]::StartNew()
    $process = [Diagnostics.Process]::new()
    $start = $process.StartInfo
    $start.FileName = $dotnet
    $start.WorkingDirectory = $root
    $start.UseShellExecute = $false
    $start.CreateNoWindow = $true
    $start.RedirectStandardOutput = $true
    $start.RedirectStandardError = $true
    $start.StandardOutputEncoding = [Text.Encoding]::UTF8
    $start.StandardErrorEncoding = [Text.Encoding]::UTF8
    $start.Environment['DOTNET_CLI_UI_LANGUAGE'] = 'en-US'
    $start.Environment['DOTNET_NOLOGO'] = '1'
    foreach ($argument in $Arguments) { $start.ArgumentList.Add($argument) }
    try {
        [void]$process.Start()
        $output = $process.StandardOutput.ReadToEndAsync()
        $errors = $process.StandardError.ReadToEndAsync()
        $timeout = !$process.WaitForExit($Limit * 1000)
        if ($timeout) {
            # 只终止本次启动的测试子进程，保留玩家正在运行的桌面版。
            $process.Kill($true)
            $process.WaitForExit()
        }
        $stdout = $output.GetAwaiter().GetResult()
        $stderr = $errors.GetAwaiter().GetResult()
        $log = Join-Path $report "$Name.log"
        $text = $stdout + [Environment]::NewLine + $stderr
        if ($timeout) { $text += "超出 $Limit 秒限制" }
        [IO.File]::WriteAllText($log, $text)
        $code = if ($timeout) { 124 } else { $process.ExitCode }
        return [pscustomobject]@{
            Name=$Name; ExitCode=$code; Seconds=[Math]::Round($watch.Elapsed.TotalSeconds,2)
            Log=$log; Output=$stdout
        }
    } finally { $process.Dispose() }
}

function Invoke-RegressionCase {
    param([string]$Name, [string]$Description, [string[]]$Arguments)
    $run = Invoke-RegressionProcess $Name $Arguments
    $results.Add(($run | Select-Object Name,ExitCode,Seconds,Log))
    if ($run.ExitCode -eq 0) {
        Write-Host "[通过] $Name  $Description  $($run.Seconds) 秒"
    } else {
        Write-Host "[失败] $Name  $Description  退出码 $($run.ExitCode)" -ForegroundColor Red
        Get-Content -LiteralPath $run.Log -Tail 10 | ForEach-Object { Write-Host $_ }
    }
}

Write-Host "报告目录 $report"
try {
    if ($Quick -and $Group) { throw '请单独选择 -Quick 或 -Group。' }
    $dotnet = (Get-Command dotnet -CommandType Application | Select-Object -First 1).Source
    $client = (Resolve-Path -LiteralPath $ClientRoot).Path
    $config = (Resolve-Path -LiteralPath (Join-Path (Split-Path $client -Parent) 'config')).Path
    if ($SavePath) {
        $SavePath = (Resolve-Path -LiteralPath $SavePath).Path
        if (!(Test-Path -LiteralPath $SavePath -PathType Leaf)) { throw '请指定 savegame.json 文件。' }
    }
    $stage = Join-Path $root 'bin/x64/Release/stage-tests/StageChecks.dll'
    $network = Join-Path $root 'bin/x64/Release/network-tests/NetworkChecks.dll'
    foreach ($project in 'StageChecks','NetworkChecks') {
        $build = Invoke-RegressionProcess "build-$project" @('build',"tests/$project/$project.csproj",'-c','Release','--nologo') 300
        if ($build.ExitCode -ne 0) { throw "构建失败，请查看 $($build.Log)" }
    }

    $manifest = Invoke-RegressionProcess 'list' @($stage,'--list')
    if ($manifest.ExitCode -ne 0) { throw "读取测试清单失败，请查看 $($manifest.Log)" }
    $cases = @($manifest.Output | ConvertFrom-Json)
    if (!$cases.Count) { throw '未发现业务测试。' }
    $cases += [pscustomobject]@{Name='network'; Description='HTTP、策略、Pomelo、模拟充值及推送'; Quick=$true}
    if ($Group) {
        $names = @($Group -split ',' | ForEach-Object { $_.Trim() })
        foreach ($name in $names) {
            if ($name -notin $cases.Name) { throw "未知测试组 $name。可选组 $($cases.Name -join ', ')" }
        }
        $cases = @($cases | Where-Object { $_.Name -in $names })
    } elseif ($Quick) { $cases = @($cases | Where-Object Quick) }
    if (!$cases.Count) { throw '没有匹配的测试组。' }

    foreach ($case in $cases) {
        $arguments = if ($case.Name -eq 'network') { @($network,$client) } else { @($stage,"--$($case.Name)",'--config',$config) }
        Invoke-RegressionCase $case.Name $case.Description $arguments
    }
    # 真实存档只参加附加检查，固定数值的玩法用例始终使用独立新角色。
    if ($SavePath) {
        Invoke-RegressionCase 'audit-copy' '存档副本入档及战力' @($stage,'--audit','--config',$config,$SavePath)
        Invoke-RegressionCase 'network-copy' '存档副本登录、充值及推送' @($network,$client,$SavePath)
    }
} catch {
    $problem = $_.Exception.Message
    Write-Host $problem -ForegroundColor Red
} finally {
    $failed = @($results | Where-Object ExitCode -ne 0).Count
    $summary = [ordered]@{
        Started=$started.ToString('o'); Seconds=[Math]::Round(((Get-Date)-$started).TotalSeconds,2)
        Passed=$results.Count-$failed; Failed=$failed; Error=$problem; Results=$results
    }
    $summary | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $report 'summary.json') -Encoding utf8
    Write-Host "通过 $($summary.Passed) 组，失败 $failed 组，共 $($summary.Seconds) 秒"
}
if ($problem -or $failed -or !$results.Count) { exit 1 }
exit 0
