@echo off
:: DESC: Show the last lines of a file (GNU tail from Git). Usage: tail [-n N] <file>
setlocal
call "%~dp0_gitbin.bat"
if not defined GITUSRBIN goto :nogit
if not exist "%GITUSRBIN%\tail.exe" goto :nogit
"%GITUSRBIN%\tail.exe" %*
endlocal & exit /b %errorlevel%
:nogit
echo tail requires Git ^(GNU tools^); install Git or run: init -f 1>&2
endlocal & exit /b 1
