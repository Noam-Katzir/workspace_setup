@echo off
:: DESC: Show the first lines of a file (GNU head from Git). Usage: head [-n N] <file>
setlocal
call "%~dp0_gitbin.bat"
if not defined GITUSRBIN goto :nogit
if not exist "%GITUSRBIN%\head.exe" goto :nogit
"%GITUSRBIN%\head.exe" %*
endlocal & exit /b %errorlevel%
:nogit
echo head requires Git ^(GNU tools^); install Git or run: init -f 1>&2
endlocal & exit /b 1
