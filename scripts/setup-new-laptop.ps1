# One-time setup on a new laptop. Prerequisite: Git for Windows (winget install Git.Git).
# Usage, in PowerShell:
#   git clone https://github.com/romeo2482/Workspace.git "$env:USERPROFILE\Workspace"
#   & "$env:USERPROFILE\Workspace\Setup-New-Laptop.cmd"
# A GitHub sign-in window opens the first time; sign in once and it is remembered.
. (Join-Path $PSScriptRoot 'common.ps1')
$ErrorActionPreference = 'Continue'
$env:GIT_TERMINAL_PROMPT = '1'   # interactive here, so the first sign-in can happen

# 1. Clone every project repo to the same place it has on the main laptop,
#    so Claude finds the same memory for each folder.
foreach ($r in $Config.repos) {
    $path = Resolve-HubPath $r.path
    if ($path -like 'D:\*' -and -not (Test-Path 'D:\') -and $r.fallbackPath) { $path = Resolve-HubPath $r.fallbackPath }
    if (Test-Path (Join-Path $path '.git')) { Write-Host "OK   $($r.name) already at $path"; continue }
    New-Item -ItemType Directory -Force (Split-Path $path) | Out-Null
    Write-Host "Cloning $($r.name) -> $path"
    git clone $r.remote $path
    if ($LASTEXITCODE -ne 0) { Write-Host "  !! Could not clone $($r.name). Check you have access to $($r.remote)" -ForegroundColor Yellow }
}

# 2. Restore Claude memory and plans
foreach ($m in $Config.claudeMemory) {
    $folder = Resolve-HubPath $m.path
    if ($folder -like 'D:\*' -and -not (Test-Path 'D:\')) { continue }
    New-Item -ItemType Directory -Force $folder | Out-Null
    Copy-Newer (Join-Path $Hub "claude\memory\$($m.key)") (Get-ClaudeProjectDir $folder)
}
Copy-Newer (Join-Path $Hub 'claude\plans') (Join-Path $env:USERPROFILE '.claude\plans')
Write-Host 'Claude memory restored.'

# 3. Turn on hourly auto-sync
& (Join-Path $PSScriptRoot 'install-auto-sync.ps1')

Write-Host ''
Write-Host 'Done. Open INDEX.md in the Workspace folder for the full list of projects and documents.' -ForegroundColor Green
Write-Host 'Note: the confidential ULS files outside the ULS-AUDIT repo are NOT on GitHub; copy them by USB or encrypted drive if needed.'
