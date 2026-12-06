# Shared helpers for the Workspace scripts (Windows PowerShell 5.1 compatible).
$ErrorActionPreference = 'Stop'
$Hub = Split-Path -Parent $PSScriptRoot
$Config = Get-Content (Join-Path $Hub 'projects.json') -Raw -Encoding UTF8 | ConvertFrom-Json

# Never let git open a credential prompt from a background run: fail fast instead.
$env:GIT_TERMINAL_PROMPT = '0'

function Resolve-HubPath([string]$p) { $p.Replace('{HOME}', $env:USERPROFILE) }

# Claude Code keeps per-folder memory in ~/.claude/projects/<folder path with every non-letter/digit turned into '-'>
function Get-ClaudeProjectDir([string]$folder) {
    $encoded = [regex]::Replace($folder, '[^A-Za-z0-9]', '-')
    Join-Path $env:USERPROFILE ".claude\projects\$encoded\memory"
}

function Write-Log([string]$msg) {
    $line = "{0:yyyy-MM-dd HH:mm:ss}  {1}" -f (Get-Date), $msg
    Write-Host $line
    Add-Content -Path (Join-Path $Hub 'scripts\sync.log') -Value $line -Encoding UTF8
}

# Copy *.md files from $from to $to, only where the source is newer (robocopy /XO).
function Copy-Newer([string]$from, [string]$to) {
    if (-not (Test-Path $from)) { return }
    New-Item -ItemType Directory -Force $to | Out-Null
    robocopy $from $to *.md /XO /NJH /NJS /NFL /NDL /NP | Out-Null
}
