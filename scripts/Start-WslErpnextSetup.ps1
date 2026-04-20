#Requires -Version 5.1
<#
.SYNOPSIS
  Enables WSL (if possible) and runs ERPNext dev setup inside Ubuntu.

.DESCRIPTION
  Best local path on Windows: Ubuntu 24.04+ on WSL2 + Bench (see Frappe docs).
  Docker is also fine for trying ERPNext: https://github.com/frappe/frappe_docker

  Run from the ERPNext repo root (this script lives in scripts/).
#>

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)

function Test-WslDistro {
    try {
        $raw = & wsl.exe -l -q 2>$null
        if ($LASTEXITCODE -ne 0) { return $false }
        $names = @($raw) | ForEach-Object { $_.ToString().Trim() } | Where-Object { $_ -ne "" }
        return ($names.Count -gt 0)
    } catch {
        return $false
    }
}

Write-Host "ERPNext Windows helper - repo: $RepoRoot" -ForegroundColor Cyan

if (-not (Test-WslDistro)) {
    $wslHint = @"
WSL does not appear to be installed or no distro is listed.

  1. Open PowerShell as Administrator and run:
       wsl --install -d Ubuntu
  2. Reboot if Windows asks you to.
  3. Complete Ubuntu first-time user setup, then run this script again.

Alternative (no WSL): install Docker Desktop, then follow:
  https://github.com/frappe/frappe_docker
"@
    Write-Host $wslHint -ForegroundColor Yellow
    exit 1
}

# Use forward slashes: raw Windows paths like C:\Users\... lose backslashes across the WSL
# boundary (e.g. \U, \S treated as escapes), which breaks wslpath.
$RepoRootForWsl = ($RepoRoot -replace '\\', '/')
$wslpathOut = & wsl.exe wslpath -a $RepoRootForWsl 2>&1
$WslPath = if ($null -ne $wslpathOut) { ([string]$wslpathOut).Trim() } else { '' }
if (-not $WslPath) {
    Write-Error "Could not convert Windows path to WSL path: $RepoRoot (wsl wslpath failed; ensure a default WSL distro is set: wsl --set-default Ubuntu)"
}

Write-Host "Running setup in WSL at: $WslPath" -ForegroundColor Green
$scriptPath = "$WslPath/scripts/setup_wsl_frappe_dev.sh"
$bashCmd = "chmod +x '$scriptPath' && bash '$scriptPath'"
& wsl.exe -e bash -lc $bashCmd
exit $LASTEXITCODE
