<#
.SYNOPSIS
  Validates the flow-antigravity-plugin bundle against Antigravity plugin conventions.
#>
[CmdletBinding()]
param(
  [string]$PluginRoot = ""
)

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($PluginRoot)) {
  $scriptDir = if ($PSScriptRoot) { $PSScriptRoot } else { Split-Path -Parent $MyInvocation.MyCommand.Path }
  $PluginRoot = Split-Path -Parent $scriptDir
}
$errors = [System.Collections.Generic.List[string]]::new()
$warnings = [System.Collections.Generic.List[string]]::new()

function Add-Err([string]$msg) { $errors.Add($msg) }
function Add-Warn([string]$msg) { $warnings.Add($msg) }

Write-Host "Validating Antigravity plugin at: $PluginRoot" -ForegroundColor Cyan

# 1. Validate plugin.json
$manifestPath = Join-Path $PluginRoot "plugin.json"
if (-not (Test-Path $manifestPath)) {
  Add-Err "Missing required file: plugin.json"
} else {
  try {
    $raw = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8
    $manifest = $raw | ConvertFrom-Json
  } catch {
    Add-Err "Invalid JSON in plugin.json: $($_.Exception.Message)"
  }

  if ($manifest) {
    $allowedKeys = @(
      "name", "displayName", "version", "description", "logo",
      "suggestedPrompts", "author", "homepage", "repository", "disabled"
    )
    foreach ($prop in $manifest.PSObject.Properties.Name) {
      if ($prop -notin $allowedKeys) {
        Add-Err "Unknown top-level field in plugin.json: '$prop' (silently discarded by Antigravity)"
      }
    }

    if ([string]::IsNullOrWhiteSpace($manifest.name)) {
      Add-Err "plugin.json: 'name' is required"
    } elseif ($manifest.name -notmatch '^[a-z0-9]+(-[a-z0-9]+)*$') {
      Add-Err "plugin.json: 'name' ('$($manifest.name)') must be lowercase kebab-case"
    }

    if ([string]::IsNullOrWhiteSpace($manifest.description)) {
      Add-Err "plugin.json: 'description' is required"
    }

    if ($manifest.logo) {
      if ($manifest.logo -match '^https?://' -or [System.IO.Path]::IsPathRooted($manifest.logo)) {
        Add-Err "plugin.json: 'logo' must be a relative path, got '$($manifest.logo)'"
      } else {
        $logoFull = Join-Path $PluginRoot $manifest.logo
        if (-not (Test-Path $logoFull)) {
          Add-Err "plugin.json: logo file not found at '$($manifest.logo)'"
        }
        if ($manifest.logo -notmatch '\.(svg|png|jpg|jpeg|webp)$') {
          Add-Err "plugin.json: unsupported logo extension in '$($manifest.logo)'"
        }
      }
    }

    if ($manifest.suggestedPrompts) {
      $count = @($manifest.suggestedPrompts).Count
      if ($count -gt 3) {
        Add-Warn "plugin.json: suggestedPrompts has $count items (Antigravity displays at most 3)"
      }
      foreach ($p in $manifest.suggestedPrompts) {
        if ([string]::IsNullOrWhiteSpace($p)) {
          Add-Err "plugin.json: suggestedPrompts contains an empty string"
        }
      }
    }
  }
}

# 2. Validate rules/AGENTS.md
$rulesPath = Join-Path $PluginRoot "rules\AGENTS.md"
if (-not (Test-Path $rulesPath)) {
  Add-Warn "No rules/AGENTS.md found"
} else {
  $ruleBytes = (Get-Item -LiteralPath $rulesPath).Length
  if ($ruleBytes -gt 24000) {
    Add-Err "rules/AGENTS.md is $ruleBytes bytes (exceeds Antigravity 24,000-byte per-file rule cap)"
  }
  $ruleContent = Get-Content -LiteralPath $rulesPath -Raw -Encoding UTF8
  if ($ruleContent.TrimStart() -match '^---\r?\n') {
    Add-Err "rules/AGENTS.md must be plain Markdown without YAML frontmatter"
  }
  Write-Host ("  [OK] rules/AGENTS.md ({0} bytes / 24,000 max)" -f $ruleBytes) -ForegroundColor Green
}

# 3. Validate skills/*/SKILL.md
$skillsDir = Join-Path $PluginRoot "skills"
$skillFolders = @(Get-ChildItem -LiteralPath $skillsDir -Directory -ErrorAction SilentlyContinue)
if ($skillFolders.Count -eq 0) {
  Add-Err "No skills found under skills/"
} else {
  foreach ($dir in $skillFolders) {
    $skillFile = Join-Path $dir.FullName "SKILL.md"
    if (-not (Test-Path $skillFile)) {
      Add-Err "Missing SKILL.md in skills/$($dir.Name)"
      continue
    }
    $text = Get-Content -LiteralPath $skillFile -Raw -Encoding UTF8
    if ($text -notmatch '(?s)^---\r?\n(.+?)\r?\n---') {
      Add-Err "skills/$($dir.Name)/SKILL.md is missing valid YAML frontmatter"
      continue
    }
    $fm = $Matches[1]
    if ($fm -match '(?m)^name:\s*(.+?)\s*$') {
      $fmName = $Matches[1].Trim('"', "'")
      if ($fmName -ne $dir.Name) {
        Add-Err "skills/$($dir.Name)/SKILL.md frontmatter name '$fmName' does not match folder name '$($dir.Name)'"
      }
    } else {
      Add-Err "skills/$($dir.Name)/SKILL.md frontmatter missing 'name'"
    }

    if ($fm -notmatch '(?m)^description:\s*.+') {
      Add-Err "skills/$($dir.Name)/SKILL.md frontmatter missing 'description'"
    }
    Write-Host ("  [OK] skill: {0}" -f $dir.Name) -ForegroundColor Green
  }
}

# 4. Validate all relative Markdown links across the repository
$mdFiles = Get-ChildItem -LiteralPath $PluginRoot -Recurse -Filter "*.md"
$linkRegex = [regex]'\[[^\]]+\]\((\./[^)#]+|\.\./[^)#]+)\)'
$checkedLinks = 0
foreach ($md in $mdFiles) {
  $content = Get-Content -LiteralPath $md.FullName -Raw -Encoding UTF8
  foreach ($m in $linkRegex.Matches($content)) {
    $checkedLinks++
    $relTarget = $m.Groups[1].Value
    $resolved = Join-Path $md.DirectoryName ($relTarget -replace '/', '\')
    if (-not (Test-Path -LiteralPath $resolved)) {
      $relSource = $md.FullName.Substring($PluginRoot.Length + 1)
      Add-Err "Broken relative link in ${relSource}: '$relTarget'"
    }
  }
}
Write-Host ("  [OK] Checked {0} relative Markdown links across {1} files" -f $checkedLinks, $mdFiles.Count) -ForegroundColor Green

# 5. Summary
if ($warnings.Count -gt 0) {
  Write-Host "`nWarnings:" -ForegroundColor Yellow
  foreach ($w in $warnings) { Write-Host "  ! $w" -ForegroundColor Yellow }
}

if ($errors.Count -gt 0) {
  Write-Host "`nValidation FAILED with $($errors.Count) error(s):" -ForegroundColor Red
  foreach ($e in $errors) { Write-Host "  x $e" -ForegroundColor Red }
  exit 1
}

Write-Host "`nValidation PASSED cleanly!" -ForegroundColor Green
exit 0
