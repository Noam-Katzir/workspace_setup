@echo off
:: DESC: Create a directory (with parents) and cd into it. Usage: mkcd <path>
if "%~1"=="" ( echo Usage: mkcd ^<path^> & exit /b 1 )
mkdir "%~1" 2>nul
cd /d "%~1"
