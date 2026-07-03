@echo off
:: DESC: Stream editor for find/replace and text transforms (GNU sed). Usage: sed 's/old/new/g' <file>
setlocal
call "%~dp0_gitbin.bat"
if not defined GITUSRBIN goto :nogit
if not exist "%GITUSRBIN%\sed.exe" goto :nogit
"%GITUSRBIN%\sed.exe" %*
endlocal & exit /b %errorlevel%
:nogit
echo sed requires Git ^(GNU tools^); install Git or run: init -f 1>&2
endlocal & exit /b 1
