@echo off
:: DESC: Search text with GNU grep (bundled with Git); falls back to findstr. Usage: grep [opts] <pattern> [files]
setlocal enabledelayedexpansion
set "GITEXE="
for /f "delims=" %%g in ('where git 2^>nul') do ( set "GITEXE=%%g" & goto :found )
:found
if defined GITEXE (
  for %%i in ("!GITEXE!") do set "GITCMD=%%~dpi"
  for %%j in ("!GITCMD:~0,-1!") do set "GITROOT=%%~dpj"
  if exist "!GITROOT!usr\bin\grep.exe" ( "!GITROOT!usr\bin\grep.exe" %* & exit /b !errorlevel! )
)
findstr %*
endlocal
