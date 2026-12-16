# Antigravity Cockpit - Universal Environment Adoption Script (Windows PowerShell)
$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoDir = Split-Path -Parent $ScriptDir
$GeminiDir = Join-Path $env:USERPROFILE ".gemini"
$SkillsTarget = Join-Path $GeminiDir "config\skills"
$PluginsTarget = Join-Path $GeminiDir "config\plugins"

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "     ANTIGRAVITY COCKPIT - ENVIRONMENT ADOPTION           " -ForegroundColor Yellow
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "Source Repository : $RepoDir"
Write-Host "Target Directory  : $GeminiDir"

New-Item -ItemType Directory -Force -Path $SkillsTarget | Out-Null
New-Item -ItemType Directory -Force -Path $PluginsTarget | Out-Null

Write-Host "[1/3] Installing Global Rules (GEMINI.md)..." -ForegroundColor Green
$GeminiMdTarget = Join-Path $GeminiDir "GEMINI.md"
if (Test-Path $GeminiMdTarget) {
    $Stamp = Get-Date -Format "yyyyMMddHHmmss"
    Copy-Item -Force $GeminiMdTarget "$GeminiMdTarget.bak.$Stamp"
}
Copy-Item -Force (Join-Path $RepoDir "GEMINI.md") $GeminiMdTarget

Write-Host "[2/3] Installing Curated Global Skills..." -ForegroundColor Green
Copy-Item -Recurse -Force (Join-Path $RepoDir "config\skills\*") $SkillsTarget

Write-Host "[3/3] Installing Plugins..." -ForegroundColor Green
Copy-Item -Recurse -Force (Join-Path $RepoDir "config\plugins\*") $PluginsTarget

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " [SUCCESS] Antigravity Cockpit adopted successfully!" -ForegroundColor Green
Write-Host "==========================================================" -ForegroundColor Cyan
