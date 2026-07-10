@echo off
:: DESC: Find files/dirs by name, size, time, etc. (GNU find from Git). Usage: gfind <path> -name "*.py"
setlocal
call "%~dp0_gitbin.bat"
if not defined GITUSRBIN goto :nogit
if not exist "%GITUSRBIN%\find.exe" goto :nogit
"%GITUSRBIN%\find.exe" %*
endlocal & exit /b %errorlevel%
:nogit
echo gfind requires Git ^(GNU tools^); install Git or run: init -f 1>&2
endlocal & exit /b 1
