# Antigravity Cockpit (son-skills) - Environment Adoption Script (Windows PowerShell 5.1+ / 7+)
$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoDir = Split-Path -Parent $ScriptDir
$HomeDir = if ($env:USERPROFILE) { $env:USERPROFILE } else { $HOME }
$GeminiDir = Join-Path $HomeDir ".gemini"
$SkillsTarget = Join-Path $GeminiDir "config\skills"
$PluginsTarget = Join-Path $GeminiDir "config\plugins"
$PdfOutDir = Join-Path $HomeDir "Documents\Antigravity-PDFs"

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "   ANTIGRAVITY COCKPIT (son-skills) - ENVIRONMENT ADOPTION" -ForegroundColor Yellow
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "Detected OS       : Windows (PowerShell $($PSVersionTable.PSVersion))"
Write-Host "Source Repository : $RepoDir"
Write-Host "Target Directory  : $GeminiDir"

New-Item -ItemType Directory -Force -Path $SkillsTarget | Out-Null
New-Item -ItemType Directory -Force -Path $PluginsTarget | Out-Null
New-Item -ItemType Directory -Force -Path $PdfOutDir | Out-Null

function Copy-TreeClean {
    param(
        [Parameter(Mandatory = $true)][string]$Source,
        [Parameter(Mandatory = $true)][string]$Destination
    )
    if (Get-Command robocopy -ErrorAction SilentlyContinue) {
        # Robocopy avoids PowerShell 5.1 Copy-Item nested-folder bugs; exit codes 0-7 indicate success
        & robocopy $Source $Destination /E /NFL /NDL /NJH /NJS /NC /NS /NP | Out-Null
        if ($LASTEXITCODE -ge 8) {
            throw "Robocopy failed with exit code $LASTEXITCODE ($Source -> $Destination)"
        }
    } else {
        Get-ChildItem -Path $Source -Force | ForEach-Object {
            Copy-Item -Path $_.FullName -Destination $Destination -Recurse -Force
        }
    }
}

Write-Host "[1/3] Installing Global Rules (GEMINI.md)..." -ForegroundColor Green
$GeminiMdTarget = Join-Path $GeminiDir "GEMINI.md"
if (Test-Path $GeminiMdTarget) {
    $Stamp = Get-Date -Format "yyyyMMddHHmmss"
    $BackupPath = "$GeminiMdTarget.bak.$Stamp"
    Copy-Item -Force $GeminiMdTarget $BackupPath
    Write-Host "      Backup saved -> $BackupPath" -ForegroundColor DarkGray
}
Copy-Item -Force (Join-Path $RepoDir "GEMINI.md") $GeminiMdTarget

Write-Host "[2/3] Installing Curated Global Skills..." -ForegroundColor Green
Copy-TreeClean -Source (Join-Path $RepoDir "config\skills") -Destination $SkillsTarget

Write-Host "[3/3] Installing Plugins..." -ForegroundColor Green
Copy-TreeClean -Source (Join-Path $RepoDir "config\plugins") -Destination $PluginsTarget

$SkillDirCount = (Get-ChildItem -Path $SkillsTarget -Directory).Count
$PluginDirCount = (Get-ChildItem -Path $PluginsTarget -Directory).Count
$TotalSkills = (Get-ChildItem -Path $SkillsTarget, $PluginsTarget -Filter "SKILL.md" -Recurse -File).Count

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " [SUCCESS] Antigravity Cockpit adopted on Windows!" -ForegroundColor Green
Write-Host " - Global Rules  : $GeminiMdTarget"
Write-Host " - Skill Folders : $SkillDirCount"
Write-Host " - Plugins       : $PluginDirCount"
Write-Host " - Total Skills  : $TotalSkills (SKILL.md)"
Write-Host " - PDF Output    : $PdfOutDir"
Write-Host "==========================================================" -ForegroundColor Cyan
