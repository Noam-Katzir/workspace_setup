@echo off
:: DESC: Jump to your coding directory. Configure with: setx CODING_DIR "D:\your\path"
if defined CODING_DIR ( set "_CDT=%CODING_DIR%" ) else ( set "_CDT=D:\Coding" )
if not exist "%_CDT%\" (
    echo Coding dir not found: %_CDT%
    echo Configure it with:  setx CODING_DIR "your\path"    ^(then open a new terminal^)
    set "_CDT="
    goto :eof
)
cd /d "%_CDT%"
set "_CDT="
