@echo off
setlocal enabledelayedexpansion
title ShooterSam - Build and Open
color 0A

echo.
echo  =====================================================
echo   ShooterSam UE5.6 - Fast Build and Launch Script
echo  =====================================================
echo.

:: ---- Paths ----
set "UE_DIR=E:\Yash\Unreal\Engine\UE_5.6"
set "PROJECT=%~dp0ShooterSam.uproject"
set "BUILD_BAT=%UE_DIR%\Engine\Build\BatchFiles\Build.bat"
set "EDITOR_EXE=%UE_DIR%\Engine\Binaries\Win64\UnrealEditor.exe"

:: ---- Validate Paths ----
if not exist "%PROJECT%" (
    color 0C
    echo [ERROR] uproject file nahi mili: "%PROJECT%"
    pause
    exit /B 1
)

if not exist "%BUILD_BAT%" (
    color 0C
    echo [ERROR] Unreal Engine Build.bat nahi mila: "%BUILD_BAT%"
    pause
    exit /B 1
)

:: ---- Step 1: Set NetFxSDK Registry Key (UBT SwarmInterface Fix) ----
echo [1/3] Checking environment and registry...
reg add "HKCU\SOFTWARE\Microsoft\Microsoft SDKs\NETFXSDK\4.6.2" /f /v KitsInstallationFolder /t REG_SZ /d "C:\Program Files (x86)\Windows Kits\NETFXSDK\4.6.2\\" >nul 2>&1

:: ---- Check if "open" argument was passed ----
if /I "%1"=="open" goto :OPEN_EDITOR

:: ---- Check if Unreal Editor is already running ----
tasklist /fi "imagename eq UnrealEditor.exe" 2>nul | findstr /i "UnrealEditor.exe" >nul
if %ERRORLEVEL% equ 0 (
    echo.
    echo  [NOTE] Unreal Editor already chal raha hai.
    echo  Agar Editor me code reload karna hai to:
    echo  - Editor ke andar Ctrl + Alt + F11 ^[Live Coding^] dabayein.
    echo  - Ya phir Editor ko close karke ye script run karein.
    echo.
)

:: ---- Step 2: Build Project ----
echo [2/3] Building ShooterSamEditor [Development ^| Win64]...
echo.
call "%BUILD_BAT%" ShooterSamEditor Win64 Development -Project="%PROJECT%" -WaitMutex

if %ERRORLEVEL% neq 0 (
    echo.
    color 0C
    echo  =====================================================
    echo   [ERROR] Build FAILED! Upar diye gaye errors check karein.
    echo  =====================================================
    echo.
    pause
    exit /B 1
)

echo.
echo  [OK] Build Succeeded!

:: ---- Check if "build" argument was passed (skip open) ----
if /I "%1"=="build" (
    echo.
    echo  [DONE] Sirf build manga tha, Editor launch nahi kiya.
    ping 127.0.0.1 -n 3 >nul
    exit /B 0
)

:OPEN_EDITOR
:: ---- Step 3: Launch Unreal Editor if not already running ----
echo.
echo [3/3] Checking Unreal Editor status...
tasklist /fi "imagename eq UnrealEditor.exe" 2>nul | findstr /i "UnrealEditor.exe" >nul
if %ERRORLEVEL% equ 0 (
    echo  [INFO] Unreal Editor pehle se hi khula hua hai!
    echo.
) else (
    echo  [INFO] Unreal Editor open ho raha hai...
    start "" "%EDITOR_EXE%" "%PROJECT%"
)

echo  =====================================================
echo   Complete! Sab set hai.
echo  =====================================================
echo.
ping 127.0.0.1 -n 3 >nul
exit /B 0
