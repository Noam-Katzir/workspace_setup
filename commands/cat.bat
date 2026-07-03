@echo off
:: DESC: Print file contents, like Unix cat (GNU cat from Git); falls back to type. Usage: cat [-n] <file> [file2 ...]
setlocal
call "%~dp0_gitbin.bat"
if not defined GITUSRBIN goto :fallback
if not exist "%GITUSRBIN%\cat.exe" goto :fallback
"%GITUSRBIN%\cat.exe" %*
endlocal & exit /b %errorlevel%
:fallback
type %*
endlocal & exit /b %errorlevel%
