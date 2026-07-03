@echo off
:: DESC: Start or stop the local MySQL80 service. Usage: msql start|stop
if "%~1"=="" (
    echo Usage: msql [start^|stop]
    exit /b 1
)

set "serviceName=MySQL80"

if /i "%~1"=="start" (
    echo Starting %serviceName%...
    net start "%serviceName%"
    exit /b %errorlevel%
)

if /i "%~1"=="stop" (
    echo Stopping %serviceName%...
    net stop "%serviceName%"
    exit /b %errorlevel%
)

echo Invalid argument: %~1
echo Usage: msql [start^|stop]
exit /b 1
