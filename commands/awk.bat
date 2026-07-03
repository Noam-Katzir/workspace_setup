@echo off
:: DESC: Field-based text processing (GNU awk). Usage: awk '{print $1}' <file>
setlocal
call "%~dp0_gitbin.bat"
if not defined GITUSRBIN goto :nogit
if not exist "%GITUSRBIN%\awk.exe" goto :nogit
"%GITUSRBIN%\awk.exe" %*
endlocal & exit /b %errorlevel%
:nogit
echo awk requires Git ^(GNU tools^); install Git or run: init -f 1>&2
endlocal & exit /b 1
