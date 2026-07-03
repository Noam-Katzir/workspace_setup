# common.ps1 - shared helpers for workspace_setup scripts.
# Dot-source this from the other scripts:  . "$PSScriptRoot\common.ps1"

$ErrorActionPreference = 'Stop'

# Where custom commands are deployed on every PC (fixed, on PATH).
$script:CommandsDir = 'C:\Documents\workspace_bin'
$script:RepoRoot    = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$script:ConfigDir   = Join-Path $script:RepoRoot 'config'
$script:CommandsSrc = Join-Path $script:RepoRoot 'commands'

function Write-Head($t) { Write-Host "`n=== $t ===" -ForegroundColor Cyan }
function Write-Ok($t)   { Write-Host "  [ok] $t"   -ForegroundColor Green }
function Write-Warn($t) { Write-Host "  [!!] $t"   -ForegroundColor Yellow }
function Write-Info($t) { Write-Host "  $t" }

function Confirm-YesNo($msg) {
    $r = Read-Host "$msg (y/N)"
    return ($r -match '^\s*(y|yes)\s*$')
}

# Add a directory to the persisted User PATH (idempotent) and to the live session.
function Add-ToUserPath($dir) {
    $cur = [Environment]::GetEnvironmentVariable('Path', 'User')
    $parts = @()
    if ($cur) { $parts = $cur -split ';' | Where-Object { $_ -ne '' } }
    if ($parts -notcontains $dir) {
        $new = (@($parts + $dir) -join ';')
        [Environment]::SetEnvironmentVariable('Path', $new, 'User')
        Write-Ok "Added to user PATH: $dir"
    } else {
        Write-Info "Already on user PATH: $dir"
    }
    if (($env:Path -split ';') -notcontains $dir) { $env:Path = "$env:Path;$dir" }
}

# --- Light init core (shared by light.ps1 and full.ps1) --------------------
function Invoke-LightInit {
    Write-Head "Deploying custom commands"
    if (-not (Test-Path $CommandsDir)) {
        New-Item -ItemType Directory -Path $CommandsDir -Force | Out-Null
        Write-Ok "Created $CommandsDir"
    }
    Copy-Item -Path (Join-Path $CommandsSrc '*') -Destination $CommandsDir -Recurse -Force
    Write-Ok "Copied commands -> $CommandsDir"
    Add-ToUserPath $CommandsDir
    Get-ChildItem $CommandsDir -Recurse -File | Unblock-File
    Write-Ok "Trusted (unblocked) command files"
}

# --- Manual, personal-only setup (never stored in this public repo) --------
function Show-ManualSetup {
    Write-Head "Manual setup (personal - not stored in this public repo)"
    $email = $null
    if (Get-Command git -ErrorAction SilentlyContinue) { $email = (git config --global user.email 2>$null) }
    if ($email) { Write-Info "Git identity is set ($email). Update if needed:" }
    else        { Write-Warn "Git identity not set. Configure it:" }
    Write-Host '    git config --global user.name  "Your Name"'
    Write-Host '    git config --global user.email "you@example.com"'
    Write-Host ""
    Write-Info "Service tokens / credentials (set your own; never commit them):"
    Write-Host '    setx GITHUB_TOKEN "ghp_xxxxxxxx"'
    Write-Host ""
    Write-Info "Full details: README.md  >  Manual setup"
}
