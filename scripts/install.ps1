# One-line installer for Windows (PowerShell):
#   irm https://raw.githubusercontent.com/hunte-av/son-skills/main/scripts/install.ps1 | iex
$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$RepoUrl = "https://github.com/hunte-av/son-skills.git"
$HomeDir = if ($env:USERPROFILE) { $env:USERPROFILE } else { $HOME }
$InstallDir = Join-Path $HomeDir ".antigravity-son-skills"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "git is not installed. Install Git for Windows first: winget install Git.Git"
    exit 1
}

if (Test-Path (Join-Path $InstallDir ".git")) {
    Write-Host "Updating existing repository in $InstallDir..." -ForegroundColor Cyan
    git -C $InstallDir pull --ff-only
} else {
    Write-Host "Cloning $RepoUrl into $InstallDir..." -ForegroundColor Cyan
    git clone --depth 1 $RepoUrl $InstallDir
}

& (Join-Path $InstallDir "scripts\adopt.ps1")
