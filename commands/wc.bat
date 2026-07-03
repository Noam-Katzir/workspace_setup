@echo off
:: DESC: Count lines, words and bytes (GNU wc). Usage: wc [-l|-w|-c] <file>
setlocal
call "%~dp0_gitbin.bat"
if not defined GITUSRBIN goto :nogit
if not exist "%GITUSRBIN%\wc.exe" goto :nogit
"%GITUSRBIN%\wc.exe" %*
endlocal & exit /b %errorlevel%
:nogit
echo wc requires Git ^(GNU tools^); install Git or run: init -f 1>&2
endlocal & exit /b 1
