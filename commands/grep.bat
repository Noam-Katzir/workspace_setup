@echo off
:: DESC: Search text with GNU grep (from Git); falls back to findstr. Usage: grep [opts] <pattern> [files]
setlocal
call "%~dp0_gitbin.bat"
if not defined GITUSRBIN goto :fallback
if not exist "%GITUSRBIN%\grep.exe" goto :fallback
"%GITUSRBIN%\grep.exe" %*
endlocal & exit /b %errorlevel%
:fallback
findstr %*
endlocal & exit /b %errorlevel%
