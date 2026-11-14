@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
REM ===================================================
REM ShareDrive Local LAN - Status Check Script (Windows Batch)
REM ===================================================

cd /d "%~dp0"

echo ==================================================
echo [CHECK] Memeriksa Status Server ShareDrive LAN...
echo ==================================================

set PORT=2323
for /f "delims=" %%p in ('node -p "require('./config.json').port||2323" 2^>nul') do (
    set PORT=%%p
)

set RUNNING=0
set PID=0

for /f "tokens=5" %%a in ('netstat -aon ^| findstr ":!PORT!" ^| findstr "LISTENING"') do (
    set RUNNING=1
    set PID=%%a
)

if "!RUNNING!"=="1" (
    echo [ONLINE] STATUS: RUNNING
    echo  - Process PID  : !PID!
    echo  - Port         : !PORT!
    echo  - URL Local    : http://localhost:!PORT!
    echo  - Admin Panel  : http://localhost:!PORT!/admin.html
    echo ==================================================
    pause
    exit /b 0
) else (
    echo [OFFLINE] STATUS: STOPPED
    echo  - Server saat ini TIDAK aktif di port !PORT!.
    echo  - Jalankan 'script-run.bat' atau 'run-background.vbs' untuk memulai.
    echo ==================================================
    pause
    exit /b 1
)
