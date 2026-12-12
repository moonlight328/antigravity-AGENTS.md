# Antigravity 全局配置一键同步脚本（Windows PowerShell）
# 用法：
#   方式 1（远程一键安装）：irm https://raw.githubusercontent.com/moonlight328/antigravity-AGENTS.md/main/install.ps1 | iex
#   方式 2（克隆后本地安装）：.\install.ps1

$ErrorActionPreference = "Stop"

$RepoRawBase = "https://raw.githubusercontent.com/moonlight328/antigravity-AGENTS.md/main"
$TargetDir = Join-Path $HOME ".gemini\config"
$Files = @("AGENTS.md", "PERSONA.md")

if (-not (Test-Path $TargetDir)) {
    New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
}

$ScriptDir = if ($PSScriptRoot) { $PSScriptRoot } else { $null }
$UseLocal = $ScriptDir -and (Test-Path (Join-Path $ScriptDir "AGENTS.md"))

foreach ($File in $Files) {
    $DestPath = Join-Path $TargetDir $File

    if (Test-Path $DestPath) {
        $BackupPath = "$DestPath.bak"
        Copy-Item -Path $DestPath -Destination $BackupPath -Force
        Write-Host "[备份] 已将原有 $File 备份至 $BackupPath" -ForegroundColor DarkGray
    }

    if ($UseLocal) {
        $SrcPath = Join-Path $ScriptDir $File
        Copy-Item -Path $SrcPath -Destination $DestPath -Force
        Write-Host "[同步] 本地复制 $File -> $DestPath" -ForegroundColor Green
    } else {
        $Url = "$RepoRawBase/$File"
        Invoke-WebRequest -Uri $Url -OutFile $DestPath -UseBasicParsing
        Write-Host "[下载] $Url -> $DestPath" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "Antigravity 全局配置已同步完成！重启或新建对话即可生效。" -ForegroundColor Cyan
