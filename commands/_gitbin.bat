@echo off
REM Internal helper (not a user command): sets GITUSRBIN to Git's usr\bin folder,
REM which holds the bundled GNU tools (grep, sed, awk, less, ...). Blank if Git is missing.
set "GITUSRBIN="
set "GITEXE="
for /f "delims=" %%g in ('where git 2^>nul') do ( set "GITEXE=%%g" & goto :found )
:found
if not defined GITEXE goto :eof
for %%i in ("%GITEXE%") do set "GITCMD=%%~dpi"
for %%j in ("%GITCMD:~0,-1%") do set "GITROOT=%%~dpj"
if exist "%GITROOT%usr\bin\" set "GITUSRBIN=%GITROOT%usr\bin"
