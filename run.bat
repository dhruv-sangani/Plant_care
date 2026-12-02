@echo off
setlocal
title Plant Care - ASP.NET Website

set PORT=5000
set SITE_DIR=%~dp0
set SITE_DIR=%SITE_DIR:~0,-1%

echo ========================================================
echo        Starting Plant Care ASP.NET Website
echo ========================================================
echo Directory: %SITE_DIR%
echo Port:      %PORT%
echo URL:       http://localhost:%PORT%/Default.aspx
echo ========================================================

:: Check for IIS Express
set "IISEXPRESS="
if exist "%ProgramFiles%\IIS Express\iisexpress.exe" (
    set "IISEXPRESS=%ProgramFiles%\IIS Express\iisexpress.exe"
) else if exist "%ProgramFiles(x86)%\IIS Express\iisexpress.exe" (
    set "IISEXPRESS=%ProgramFiles(x86)%\IIS Express\iisexpress.exe"
)

if "%IISEXPRESS%"=="" (
    echo [ERROR] IIS Express was not found on this machine!
    echo Please install IIS Express or open Plant_care.sln in Visual Studio.
    pause
    exit /b 1
)

:: Ensure bin\Plant_care.dll exists, or build using MSBuild if available
if not exist "%SITE_DIR%\bin\Plant_care.dll" (
    for %%M in (
        "%ProgramFiles%\Microsoft Visual Studio\18\Community\MSBuild\Current\Bin\MSBuild.exe"
        "%ProgramFiles%\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe"
        "%ProgramFiles(x86)%\Microsoft Visual Studio\2019\Community\MSBuild\Current\Bin\MSBuild.exe"
    ) do (
        if exist %%M (
            echo Building Plant_care.sln...
            %%M "%SITE_DIR%\Plant_care.sln" /t:Build /p:Configuration=Debug /v:minimal
            goto :built
        )
    )
)
:built

:: Launch browser in 2 seconds
start "" powershell -NoProfile -Command "Start-Sleep -Seconds 2; Start-Process 'http://localhost:%PORT%/Default.aspx'"

:: Start IIS Express
echo Running website with IIS Express...
echo Press Ctrl+C or close this window to stop the server.
echo.
"%IISEXPRESS%" /path:"%SITE_DIR%" /port:%PORT%

pause
