@echo off
:: workspace_setup entrypoint.
:: Run from inside the repo:  init -l   (light)   |   init -f   (full)
setlocal
set "REPO=%~dp0"
set "MODE=%~1"

if /i "%MODE%"=="-l"      goto light
if /i "%MODE%"=="-light"  goto light
if /i "%MODE%"=="-f"      goto full
if /i "%MODE%"=="-full"   goto full
goto usage

:light
powershell -NoProfile -ExecutionPolicy Bypass -File "%REPO%scripts\light.ps1"
goto end

:full
powershell -NoProfile -ExecutionPolicy Bypass -File "%REPO%scripts\full.ps1"
goto end

:usage
echo.
echo   workspace_setup - set up your ideal workspace on this PC
echo.
echo   Usage:
echo     init -l ^| -light    Deploy custom + Linux-like commands to PATH and trust them
echo     init -f ^| -full     Light init, plus install/configure VS Code, Python, Git, Node.js
echo.
echo   After init, type  cmds  to list every command.
echo.

:end
endlocal
