# Prints every command in the folder alongside its ':: DESC:' line.
param([string]$Dir = $PSScriptRoot)

Write-Host ""
Write-Host "Workspace commands:" -ForegroundColor Cyan
Get-ChildItem $Dir -Filter *.bat | Where-Object { $_.BaseName -notlike '_*' } | Sort-Object Name | ForEach-Object {
    $m = Select-String -Path $_.FullName -Pattern '^::\s*DESC:\s*(.*)$' | Select-Object -First 1
    $desc = if ($m) { $m.Matches.Groups[1].Value.Trim() } else { '' }
    "{0,-12} {1}" -f $_.BaseName, $desc
}
Write-Host ""
Write-Host "Run 'init -full' from the repo to also set up VS Code / Python / Git / Node." -ForegroundColor DarkGray
