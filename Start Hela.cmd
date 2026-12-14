@echo off
setlocal
set "APP=%~dp0Hela.html"
if not exist "%APP%" (
    echo Hela.html is missing. Extract the entire Hela - Send Off folder first.
    pause
    exit /b 1
)
set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" set "EDGE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" set "EDGE=%LOCALAPPDATA%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" (
    start "" "%APP%"
    exit /b
)
start "" "%EDGE%" --app="%APP%"
