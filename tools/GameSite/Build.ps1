#requires -Version 7.2
param([string]$Output = (Join-Path ([Environment]::GetFolderPath('DesktopDirectory')) '游戏介绍站'))
$ErrorActionPreference='Stop'
$work=Join-Path $PSScriptRoot "../../_analysis/site-$([guid]::NewGuid().ToString('N'))"
$stage=Join-Path $work 'zm5-site'
$null=New-Item -ItemType Directory -Force -Path "$stage/public/journey","$work/read",$Output
$lines=@(foreach($item in Get-ChildItem "$PSScriptRoot/public" -Recurse -File){
    $path=[IO.Path]::GetRelativePath($PSScriptRoot,$item.FullName).Replace('\','/')
    if($path -cnotmatch '^public/(index\.html|journey/[\w-]+\.(png|webp|svg|js|css))$'){throw "非公开文件 $path"}
    $target="$stage/$path"
    if($item.Extension -in '.html','.css','.js','.svg'){
        $body=[IO.File]::ReadAllText($item.FullName).Replace("`r`n","`n")
        if($body -match '114\.55\.28\.31|/v1/check|admin\.txt|signing\.pem|license-server\.txt'){throw "含内部部署信息 $path"}
        [IO.File]::WriteAllText($target,$body)
    }else{Copy-Item -LiteralPath $item.FullName -Destination $target}
    (Get-FileHash $target).Hash.ToLowerInvariant()+'  '+$path
})
[IO.File]::WriteAllText("$stage/SHA256SUMS",($lines -join "`n")+"`n")
foreach($name in 'deploy.py','README.md'){
    [IO.File]::WriteAllText("$stage/$name",[IO.File]::ReadAllText("$PSScriptRoot/$name").Replace("`r`n","`n"))
}
$archive="zm5-site.tar.gz"
tar -czf "$work/$archive" -C $work zm5-site
if($LASTEXITCODE){throw '压缩失败'}
tar -xzf "$work/$archive" -C "$work/read"
if($LASTEXITCODE){throw '解压失败'}
$read="$work/read/zm5-site"
if(@(Get-ChildItem $read -File -Recurse).Count -ne $lines.Count+3){throw '包内文件数异常'}
foreach($file in Get-ChildItem $stage -File -Recurse){
    $relative=[IO.Path]::GetRelativePath($stage,$file.FullName)
    if((Get-FileHash $file.FullName).Hash -ne (Get-FileHash "$read/$relative").Hash){throw "回读失败 $relative"}
}
Copy-Item "$work/$archive" $Output
Copy-Item "$stage/README.md" "$Output/部署说明.md"
Copy-Item "$stage/public" -Destination $Output -Recurse -Force
Get-FileHash "$Output/$archive" | Format-List Hash,Path
Write-Output "已校验 $($lines.Count) 个公开文件，部署测试目录 $read"
