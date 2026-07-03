@echo off
:: DESC: Vim terminal text editor (from Git). Usage: vim <file>
setlocal
call "%~dp0_gitbin.bat"
if not defined GITUSRBIN goto :nogit
if not exist "%GITUSRBIN%\vim.exe" goto :nogit
"%GITUSRBIN%\vim.exe" %*
endlocal & exit /b %errorlevel%
:nogit
echo vim requires Git ^(GNU tools^); install Git or run: init -f 1>&2
endlocal & exit /b 1
