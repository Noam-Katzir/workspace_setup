@echo off
:: DESC: Simple terminal text editor (GNU nano from Git). Usage: nano <file>
setlocal
call "%~dp0_gitbin.bat"
if not defined GITUSRBIN goto :nogit
if not exist "%GITUSRBIN%\nano.exe" goto :nogit
"%GITUSRBIN%\nano.exe" %*
endlocal & exit /b %errorlevel%
:nogit
echo nano requires Git ^(GNU tools^); install Git or run: init -f 1>&2
endlocal & exit /b 1
