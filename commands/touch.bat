@echo off
:: DESC: Create a file if missing, or update its timestamp. Usage: touch <file>
if "%~1"=="" ( echo Usage: touch ^<file^> & exit /b 1 )
if exist "%~1" ( copy /b "%~1" +,, "%~1" >nul ) else ( type nul > "%~1" )
