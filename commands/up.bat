@echo off
:: DESC: Go up one or more directory levels. Usage: up [n]
setlocal enabledelayedexpansion
if "%~1"=="" ( set "N=1" ) else ( set /a "N=%~1" 2>nul )
if not defined N set "N=1"
if !N! LSS 1 set "N=1"
set "P=."
for /l %%i in (1,1,!N!) do set "P=!P!\.."
endlocal & cd /d "%P%"
