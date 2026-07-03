# light.ps1 - deploy custom commands to PATH and trust them.
. "$PSScriptRoot\common.ps1"

Write-Head "workspace_setup: LIGHT init"
Invoke-LightInit

Write-Head "Light init complete"
Write-Info "PATH is already live in this window. New terminals pick it up automatically."
Write-Info "Type 'cmds' to list every command."

Show-ManualSetup
