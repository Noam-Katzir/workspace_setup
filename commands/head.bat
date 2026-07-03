@echo off
:: DESC: Show the first lines of a file (GNU head from Git). Usage: head [-n N] <file>
setlocal enabledelayedexpansion
set "GITEXE="
for /f "delims=" %%g in ('where git 2^>nul') do ( set "GITEXE=%%g" & goto :found )
:found
if defined GITEXE (
  for %%i in ("!GITEXE!") do set "GITCMD=%%~dpi"
  for %%j in ("!GITCMD:~0,-1!") do set "GITROOT=%%~dpj"
  if exist "!GITROOT!usr\bin\head.exe" ( "!GITROOT!usr\bin\head.exe" %* & exit /b !errorlevel! )
)
echo head requires Git ^(for GNU coreutils^); install Git or run: init -f 1>&2
exit /b 1
endlocal
