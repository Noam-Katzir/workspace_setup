@echo off
:: DESC: Show the last lines of a file (GNU tail from Git). Usage: tail [-n N] <file>
setlocal enabledelayedexpansion
set "GITEXE="
for /f "delims=" %%g in ('where git 2^>nul') do ( set "GITEXE=%%g" & goto :found )
:found
if defined GITEXE (
  for %%i in ("!GITEXE!") do set "GITCMD=%%~dpi"
  for %%j in ("!GITCMD:~0,-1!") do set "GITROOT=%%~dpj"
  if exist "!GITROOT!usr\bin\tail.exe" ( "!GITROOT!usr\bin\tail.exe" %* & exit /b !errorlevel! )
)
echo tail requires Git ^(for GNU coreutils^); install Git or run: init -f 1>&2
exit /b 1
endlocal
