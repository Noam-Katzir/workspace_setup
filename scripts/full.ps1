# full.ps1 - light init, plus detect / install / configure core programs.
# APPLY ONLY: configs come from the committed golden master in config\.
. "$PSScriptRoot\common.ps1"

# --- config appliers -------------------------------------------------------
function Apply-VSCode {
    $src = Join-Path $ConfigDir 'vscode'
    $dst = Join-Path $env:APPDATA 'Code\User'
    if (-not (Test-Path $src)) { Write-Info "no VS Code config stored"; return }
    if (-not (Test-Path $dst)) { New-Item -ItemType Directory -Path $dst -Force | Out-Null }
    foreach ($f in 'settings.json', 'keybindings.json') {
        $s = Join-Path $src $f
        if (Test-Path $s) { Copy-Item $s (Join-Path $dst $f) -Force; Write-Ok "applied $f" }
    }
    $extFile = Join-Path $src 'extensions.txt'
    if (Test-Path $extFile) {
        $installed = @(& code --list-extensions 2>$null)
        $want = Get-Content $extFile | Where-Object { $_ -and $_.Trim() }
        foreach ($e in $want) {
            if ($installed -contains $e) { Write-Info "ext present: $e" }
            else { Write-Info "installing ext: $e"; & code --install-extension $e --force | Out-Null }
        }
    }
}

function Apply-Git {
    $f = Join-Path $ConfigDir 'git\gitconfig.safe'
    if (-not (Test-Path $f)) { Write-Info "no git config stored"; return }
    Get-Content $f | Where-Object { $_ -match '=' } | ForEach-Object {
        $k, $v = $_ -split '=', 2
        git config --global $k.Trim() $v
    }
    Write-Ok "applied impersonal git settings"
}

function Apply-Node {
    $f = Join-Path $ConfigDir 'node\npm-globals.txt'
    if (-not (Test-Path $f)) { Write-Info "no npm globals stored"; return }
    $pkgs = Get-Content $f | Where-Object { $_ -and $_.Trim() }
    if (-not $pkgs) { Write-Info "no global npm packages to restore"; return }
    if (Confirm-YesNo "  Install $($pkgs.Count) global npm package(s)?") {
        foreach ($p in $pkgs) { & npm i -g $p }
        Write-Ok "restored global npm packages"
    }
}

function Apply-Python {
    $f = Join-Path $ConfigDir 'python\pip.ini'
    if (Test-Path $f) {
        $dst = Join-Path $env:APPDATA 'pip'
        if (-not (Test-Path $dst)) { New-Item -ItemType Directory -Path $dst -Force | Out-Null }
        Copy-Item $f (Join-Path $dst 'pip.ini') -Force
        Write-Ok "applied pip.ini"
    } else { Write-Info "no pip config to apply" }
}

# --- main ------------------------------------------------------------------
Write-Head "workspace_setup: FULL init"
Invoke-LightInit

$apps = @(
    @{ Name = 'Git';     Cmd = 'git';    Id = 'Git.Git';                    Apply = { Apply-Git } },
    @{ Name = 'Python';  Cmd = 'python'; Id = 'Python.Python.3.13';         Apply = { Apply-Python } },
    @{ Name = 'Node.js'; Cmd = 'node';   Id = 'OpenJS.NodeJS';              Apply = { Apply-Node } },
    @{ Name = 'VS Code'; Cmd = 'code';   Id = 'Microsoft.VisualStudioCode'; Apply = { Apply-VSCode } }
)

foreach ($a in $apps) {
    Write-Head $a.Name
    $present = [bool](Get-Command $a.Cmd -ErrorAction SilentlyContinue)
    if (-not $present) {
        if (Confirm-YesNo "  $($a.Name) not found. Install via winget?") {
            winget install --id $a.Id -e --accept-source-agreements --accept-package-agreements
            $present = [bool](Get-Command $a.Cmd -ErrorAction SilentlyContinue)
            if ($present) { Write-Ok "installed" } else { Write-Warn "install did not complete; skipping config"; continue }
        } else {
            Write-Warn "skipped install; skipping config"
            continue
        }
    } else {
        Write-Ok "already installed"
    }
    & $a.Apply
}

Write-Head "Full init complete"
Show-ManualSetup
