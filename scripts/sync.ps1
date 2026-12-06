# Two-way sync of the Workspace hub with GitHub, plus Claude memory and the project repos.
# Run by hand (Sync-Now.cmd) or hourly by the scheduled task (install-auto-sync.cmd).
. (Join-Path $PSScriptRoot 'common.ps1')
$ErrorActionPreference = 'Continue'

# 1. Claude memory + plans: this laptop -> hub
foreach ($m in $Config.claudeMemory) {
    $local = Get-ClaudeProjectDir (Resolve-HubPath $m.path)
    Copy-Newer $local (Join-Path $Hub "claude\memory\$($m.key)")
}
Copy-Newer (Join-Path $env:USERPROFILE '.claude\plans') (Join-Path $Hub 'claude\plans')

# 2. Commit and exchange with GitHub
Push-Location $Hub
git add -A 2>&1 | Out-Null
git diff --cached --quiet
if ($LASTEXITCODE -ne 0) {
    git commit -q -m ("Sync from {0} {1:yyyy-MM-dd HH:mm}" -f $env:COMPUTERNAME, (Get-Date)) | Out-Null
}
$pull = git pull --rebase --autostash -q 2>&1
if ($LASTEXITCODE -ne 0) { Write-Log "Hub pull FAILED: $pull" } else {
    $push = git push -q 2>&1
    if ($LASTEXITCODE -ne 0) { Write-Log "Hub push FAILED: $push" } else { Write-Log 'Hub synced' }
}
Pop-Location

# 3. Claude memory + plans: hub -> this laptop (picks up notes made on the other laptop)
foreach ($m in $Config.claudeMemory) {
    $folder = Resolve-HubPath $m.path
    if (-not (Test-Path $folder)) { continue }
    Copy-Newer (Join-Path $Hub "claude\memory\$($m.key)") (Get-ClaudeProjectDir $folder)
}
Copy-Newer (Join-Path $Hub 'claude\plans') (Join-Path $env:USERPROFILE '.claude\plans')

# 4. Project repos: fast-forward only, and only when there is no local work in progress.
#    Nothing is ever pushed automatically from a project repo.
foreach ($r in $Config.repos) {
    $path = Resolve-HubPath $r.path
    if (-not (Test-Path (Join-Path $path '.git')) -and $r.fallbackPath) { $path = Resolve-HubPath $r.fallbackPath }
    if (-not (Test-Path (Join-Path $path '.git'))) { Write-Log "$($r.name): not cloned on this laptop"; continue }
    Push-Location $path
    $dirty = git status --porcelain
    if ($dirty) { Write-Log "$($r.name): has local changes, skipped pull (commit/push them yourself)" }
    else {
        $out = git pull --ff-only -q 2>&1
        if ($LASTEXITCODE -ne 0) { Write-Log "$($r.name): pull failed: $out" }
        $ahead = git rev-list --count '@{u}..HEAD' 2>$null
        if ($ahead -and [int]$ahead -gt 0) { Write-Log "$($r.name): $ahead commit(s) not pushed yet" }
        else { Write-Log "$($r.name): up to date" }
    }
    Pop-Location
}
