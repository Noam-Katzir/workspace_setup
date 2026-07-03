@echo off
:: DESC: Scroll through a file or piped output one page at a time (GNU less). Usage: less <file>  or  cmd | less
setlocal
call "%~dp0_gitbin.bat"
if not defined GITUSRBIN goto :nogit
if not exist "%GITUSRBIN%\less.exe" goto :nogit
"%GITUSRBIN%\less.exe" %*
endlocal & exit /b %errorlevel%
:nogit
echo less requires Git ^(GNU tools^); install Git or run: init -f 1>&2
endlocal & exit /b 1
