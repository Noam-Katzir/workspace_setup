@echo off
:: DESC: Open a file/folder in its default app; no arg opens the current folder. Usage: open [path]
if "%~1"=="" ( start "" . ) else ( start "" %* )
