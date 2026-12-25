#requires -Version 7.2
param([string]$Output = (Join-Path ([Environment]::GetFolderPath('DesktopDirectory')) '游戏授权管理'))
$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path "$PSScriptRoot/../../..").Path
$work = Join-Path $repo ('_analysis/ubuntu-' + [guid]::NewGuid().ToString('N'))
$stage = Join-Path $work 'zm5-license'
$publish = Join-Path $work 'publish'
$null = New-Item -ItemType Directory -Path "$stage/app","$work/verify",$Output -Force
dotnet publish "$PSScriptRoot/../LicenseAuthority.csproj" -c Release --no-self-contained -p:UseAppHost=false -p:DebugType=None -o $publish
if ($LASTEXITCODE) { throw '发布失败' }
$files = @('LicenseAuthority.dll','LicenseAuthority.runtimeconfig.json','LicenseAuthority.deps.json',
    'LicenseAuthority.staticwebassets.endpoints.json','Microsoft.Data.Sqlite.dll','SQLitePCLRaw.core.dll',
    'SQLitePCLRaw.batteries_v2.dll','SQLitePCLRaw.provider.e_sqlite3.dll')
foreach($rid in 'linux-x64','linux-arm64') {
    $native = "runtimes/$rid/native/libe_sqlite3.so"
    $header = [IO.File]::ReadAllBytes("$publish/$native")
    if([BitConverter]::ToString($header,0,5) -ne '7F-45-4C-46-02' -or
       [BitConverter]::ToUInt16($header,18) -ne @{'linux-x64'=62;'linux-arm64'=183}[$rid]) {throw "SQLite 架构不匹配 $rid"}
    $null=New-Item -ItemType Directory -Path "$stage/app/runtimes/$rid/native" -Force
    $files+=$native
}
foreach($file in $files){Copy-Item -LiteralPath "$publish/$file" -Destination "$stage/app/$file"}
foreach($file in 'install.sh','ip-https.sh','upgrade.sh','Caddyfile.template','zm5-license.service','README.md'){
    $body = [IO.File]::ReadAllText("$PSScriptRoot/$file").Replace("`r`n","`n")
    [IO.File]::WriteAllText("$stage/$file",$body)
}
Copy-Item "$repo/Services/Licensing/AuthorityPublic.pem" $stage
$manifest = @(Get-ChildItem $stage -Recurse -File | ForEach-Object {
    $name=[IO.Path]::GetRelativePath($stage,$_.FullName).Replace('\','/')
    (Get-FileHash -LiteralPath $_.FullName).Hash.ToLowerInvariant()+'  '+$name
})
[IO.File]::WriteAllText("$stage/SHA256SUMS",($manifest -join "`n")+"`n")
$archive = "$work/zm5-license-ubuntu24.tar.gz"
tar -czf $archive -C $work zm5-license
if($LASTEXITCODE){throw '打包失败'}
tar -xzf $archive -C "$work/verify"
if($LASTEXITCODE){throw '回读失败'}
$read="$work/verify/zm5-license"
if(@(Get-ChildItem $read -File -Recurse).Count -ne $manifest.Count+1){throw '文件数量不符'}
foreach($file in Get-ChildItem $stage -Recurse -File){
    $path=[IO.Path]::GetRelativePath($stage,$file.FullName)
    if((Get-FileHash $file.FullName).Hash -ne (Get-FileHash "$read/$path").Hash){throw "文件校验失败 $path"}
}
Copy-Item $archive -Destination $Output
Copy-Item "$stage/README.md" -Destination "$Output/Ubuntu部署说明.md"
Get-FileHash "$Output/zm5-license-ubuntu24.tar.gz" | Format-List Hash,Path
Write-Output "回读完成 $($manifest.Count+1) 个文件，路径 $read"
