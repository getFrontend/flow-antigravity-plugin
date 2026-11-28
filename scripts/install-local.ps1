<#
.SYNOPSIS
  Installs or uninstalls flow-antigravity-plugin into ~/.gemini/config/plugins/.
.EXAMPLE
  .\scripts\install-local.ps1
  .\scripts\install-local.ps1 -Mode Copy
  .\scripts\install-local.ps1 -Uninstall
#>
[CmdletBinding()]
param(
  [ValidateSet("Junction", "Copy")]
  [string]$Mode = "Junction",
  [switch]$Force,
  [switch]$SkipValidation,
  [switch]$Uninstall
)

$ErrorActionPreference = "Stop"
$scriptDir = if ($PSScriptRoot) { $PSScriptRoot } else { Split-Path -Parent $MyInvocation.MyCommand.Path }
$pluginRoot = Split-Path -Parent $scriptDir
$manifest = Get-Content -LiteralPath (Join-Path $pluginRoot "plugin.json") -Raw -Encoding UTF8 | ConvertFrom-Json
$pluginName = $manifest.name
$pluginsDir = Join-Path $HOME ".gemini\config\plugins"
$targetPath = Join-Path $pluginsDir $pluginName

if ($Uninstall) {
  if (-not (Test-Path -LiteralPath $targetPath)) {
    Write-Host "Plugin is not installed at $targetPath" -ForegroundColor Yellow
    exit 0
  }
  $item = Get-Item -LiteralPath $targetPath -Force
  if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
    cmd /c rmdir "`"$targetPath`""
  } else {
    Remove-Item -LiteralPath $targetPath -Recurse -Force
  }
  Write-Host "Removed $targetPath" -ForegroundColor Green
  exit 0
}

if (-not $SkipValidation) {
  & (Join-Path $scriptDir "validate-plugin.ps1") -PluginRoot $pluginRoot
  if ($LASTEXITCODE -ne 0) {
    throw "Validation failed. Fix errors before installing."
  }
}

New-Item -ItemType Directory -Force -Path $pluginsDir | Out-Null

if (Test-Path -LiteralPath $targetPath) {
  if (-not $Force) {
    throw "Target already exists: $targetPath. Re-run with -Force to replace it."
  }
  $existing = Get-Item -LiteralPath $targetPath -Force
  if ($existing.Attributes -band [IO.FileAttributes]::ReparsePoint) {
    cmd /c rmdir "`"$targetPath`""
  } else {
    Remove-Item -LiteralPath $targetPath -Recurse -Force
  }
}

if ($Mode -eq "Junction") {
  New-Item -ItemType Junction -Path $targetPath -Target $pluginRoot | Out-Null
  Write-Host "Linked plugin via NTFS Junction: $targetPath -> $pluginRoot" -ForegroundColor Green
} else {
  New-Item -ItemType Directory -Force -Path $targetPath | Out-Null
  $itemsToCopy = @("plugin.json", "LICENSE", "README.md", "assets", "rules", "skills", "docs")
  foreach ($rel in $itemsToCopy) {
    $src = Join-Path $pluginRoot $rel
    if (Test-Path -LiteralPath $src) {
      Copy-Item -LiteralPath $src -Destination (Join-Path $targetPath $rel) -Recurse -Force
    }
  }
  Write-Host "Copied plugin bundle to: $targetPath" -ForegroundColor Green
}

Write-Host "`nDone! Open Antigravity Customizations -> Plugins to confirm '$($manifest.displayName)' ($pluginName) is enabled." -ForegroundColor Cyan
