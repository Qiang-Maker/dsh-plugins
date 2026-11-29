# 需要 PowerShell 5.1+ / pwsh
<#
.SYNOPSIS
  按 plugins.json 安装 DSH UI 插件。
.EXAMPLE
  .\install.ps1 -List
  .\install.ps1 -Plugin dsh-client-ui-quote
  .\install.ps1 -Category annotate
.EXAMPLE
  # dsh 不在 PATH 时显式指定
  .\install.ps1 -Plugin dsh-client-ui-quote -Dsh "D:\software\DeepSeek Harness\resources\runtime\cli\bin\dsh.cmd"
#>
[CmdletBinding()]
param(
    [string]$Profile = 'desktop',
    [switch]$List,
    [switch]$All,
    [string]$Plugin,
    [string]$Category,
    [string]$Dsh
)

$ErrorActionPreference = 'Stop'
$catalogPath = Join-Path $PSScriptRoot 'plugins.json'
if (-not (Test-Path $catalogPath)) { throw "找不到 plugins.json：$catalogPath" }
$catalog = Get-Content $catalogPath -Raw -Encoding UTF8 | ConvertFrom-Json

function Resolve-DshCommand {
    if ($Dsh) {
        if (-not (Test-Path $Dsh)) { throw "指定的 dsh 不存在：$Dsh" }
        return $Dsh
    }
    $cmd = Get-Command dsh -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }

    # 桌面版：从 DSH_INSTALL_DIR 反推安装根目录
    if ($env:DSH_INSTALL_DIR -and $env:DSH_INSTALL_DIR -match '^(?<root>.+?)\\resources\\') {
        $candidate = Join-Path $Matches.root 'resources\runtime\cli\bin\dsh.cmd'
        if (Test-Path $candidate) { return $candidate }
    }
    foreach ($p in @(
            (Join-Path $env:LOCALAPPDATA 'Programs\DeepSeek Harness\resources\runtime\cli\bin\dsh.cmd'),
            'D:\software\DeepSeek Harness\resources\runtime\cli\bin\dsh.cmd')) {
        if (Test-Path $p) { return $p }
    }
    return $null   # 交给 npx
}

function Invoke-Add([object]$item) {
    $spec = $item.install
    $dshExe = Resolve-DshCommand
    Write-Host "==> 安装 $($item.id) ($($item.version))" -ForegroundColor Cyan
    if ($dshExe) {
        & $dshExe plugin --profile $Profile add $spec
    }
    else {
        Write-Host "    未找到 dsh CLI，改用 npx" -ForegroundColor DarkYellow
        & npx --yes -p '@deepseek-ai/dsh' dsh plugin --profile $Profile add $spec
    }
    if ($LASTEXITCODE -ne 0) { Write-Warning "安装 $($item.id) 失败（退出码 $LASTEXITCODE）" }
}

if ($List) {
    $catalog.plugins |
    Select-Object @{n = '分类'; e = { $c = $_.category; ($catalog.categories | Where-Object id -eq $c).title } },
                  id, version, @{n = '来源'; e = { $_.source } } |
    Format-Table -AutoSize
    return
}

$selected = @($catalog.plugins)
if (-not $All) {
    if ($Plugin) { $selected = @($selected | Where-Object { $_.id -eq $Plugin -or $_.install -eq $Plugin }) }
    elseif ($Category) { $selected = @($selected | Where-Object category -eq $Category) }
    else {
        Write-Host '需要 -List / -All / -Plugin <name> / -Category <id> 之一。' -ForegroundColor Yellow
        Write-Host "可选分类：$($catalog.categories.id -join ', ')"
        return
    }
}

if ($selected.Count -eq 0) { Write-Warning '没有匹配的条目。'; return }

Write-Host "profile = $Profile，共 $($selected.Count) 条" -ForegroundColor Green
foreach ($item in $selected) { Invoke-Add $item }
Write-Host '完成。bundle 类插件请彻底退出桌面版再重开。' -ForegroundColor Green
