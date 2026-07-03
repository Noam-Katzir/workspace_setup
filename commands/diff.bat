@echo off
:: DESC: Compare two files line by line (GNU diff). Usage: diff <file1> <file2>
setlocal
call "%~dp0_gitbin.bat"
if not defined GITUSRBIN goto :nogit
if not exist "%GITUSRBIN%\diff.exe" goto :nogit
"%GITUSRBIN%\diff.exe" %*
endlocal & exit /b %errorlevel%
:nogit
echo diff requires Git ^(GNU tools^); install Git or run: init -f 1>&2
endlocal & exit /b 1
