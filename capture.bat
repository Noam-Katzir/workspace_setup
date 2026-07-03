@echo off
:: Snapshot THIS PC's impersonal program config into the repo (config\).
:: Usage:  capture           write the config into the repo
::         capture -diff     preview changes without writing
setlocal
set "REPO=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%REPO%scripts\capture.ps1" %*
endlocal
