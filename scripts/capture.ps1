# capture.ps1 - snapshot THIS PC's IMPERSONAL config into the repo (config\).
# Never captures identity or secrets (public repo). Use -diff to preview.
param([switch]$diff)
. "$PSScriptRoot\common.ps1"

# Replace this machine's home path with VS Code's portable ${userHome} token.
function Scrub($text) {
    if ($null -eq $text) { return $text }
    $escaped = [regex]::Escape($env:USERPROFILE)
    return ($text -replace $escaped, '${userHome}')
}

$items = @()  # each: @{ Rel = 'sub\file'; Content = '...' }

# --- VS Code ---
$vsUser = Join-Path $env:APPDATA 'Code\User'
foreach ($f in 'settings.json', 'keybindings.json') {
    $p = Join-Path $vsUser $f
    if (Test-Path $p) { $items += @{ Rel = "vscode\$f"; Content = Scrub (Get-Content $p -Raw) } }
}
$ext = @(& code --list-extensions 2>$null)
if ($ext.Count) { $items += @{ Rel = 'vscode\extensions.txt'; Content = (($ext -join "`n") + "`n") } }

# --- Git (impersonal keys only: NO user.*, NO credential.*, NO absolute editor path) ---
$allow = '^(core|filter|http|init|alias|pull|push|fetch|merge|rebase|diff|color)\.'
$gitLines = @(git config --global --list 2>$null |
    Where-Object { $_ -match $allow -and $_ -notmatch '^core\.editor=' })
$items += @{ Rel = 'git\gitconfig.safe'; Content = (($gitLines -join "`n") + "`n") }

# --- Node global packages (names only, excluding npm itself) ---
$names = @()
try {
    $json = (& npm ls -g --depth=0 --json 2>$null | Out-String | ConvertFrom-Json)
    if ($json.dependencies) { $names = @($json.dependencies.PSObject.Properties.Name | Where-Object { $_ -ne 'npm' }) }
} catch { }
$items += @{ Rel = 'node\npm-globals.txt'; Content = (($names -join "`n") + "`n") }

# --- write or diff ---
if ($diff) { Write-Head "Capture preview (-diff): no files written" }
else       { Write-Head "Capturing config into repo" }
foreach ($it in $items) {
    $full = Join-Path $ConfigDir $it.Rel
    if ($diff) {
        $old = if (Test-Path $full) { Get-Content $full -Raw } else { '' }
        if ($old -eq $it.Content) { Write-Info "unchanged: $($it.Rel)"; continue }
        Write-Head "DIFF: $($it.Rel)"
        Compare-Object ($old -split "`r?`n") ($it.Content -split "`r?`n") -CaseSensitive |
            ForEach-Object {
                if ($_.SideIndicator -eq '=>') { Write-Host "  + $($_.InputObject)" -ForegroundColor Green }
                else { Write-Host "  - $($_.InputObject)" -ForegroundColor Red }
            }
    } else {
        $dir = Split-Path $full -Parent
        if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
        Set-Content -Path $full -Value $it.Content -NoNewline -Encoding UTF8
        Write-Ok "wrote $($it.Rel)"
    }
}

if (-not $diff) {
    Write-Head "Done"
    Write-Warn "Review every file under config\ for personal data before committing (public repo)."
}
