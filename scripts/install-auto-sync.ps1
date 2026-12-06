# Registers a per-user scheduled task that runs sync.ps1 every hour, hidden. No admin rights needed.
$launcher = Join-Path $PSScriptRoot 'sync-hidden.vbs'
$taskName = 'Workspace GitHub Sync'
schtasks /Create /F /TN $taskName /SC HOURLY /MO 1 /TR "wscript.exe `"$launcher`"" | Out-Null
if ($LASTEXITCODE -eq 0) { Write-Host "Auto-sync on: '$taskName' runs every hour. Log: scripts\sync.log" }
else { Write-Host "Could not create the scheduled task (exit $LASTEXITCODE). Use Sync-Now.cmd by hand." -ForegroundColor Yellow }
