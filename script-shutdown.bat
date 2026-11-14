@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
REM ===================================================
REM ShareDrive Local LAN - Shutdown Script (Windows Batch)
REM ===================================================

cd /d "%~dp0"

echo ==================================================
echo [STOP] Menghentikan Aplikasi ShareDrive Local LAN...
echo ==================================================

set PORT=2323
for /f "delims=" %%p in ('node -p "require('./config.json').port||2323" 2^>nul') do (
    set PORT=%%p
)

set FOUND=0
for /f "tokens=5" %%a in ('netstat -aon ^| findstr ":!PORT!" ^| findstr "LISTENING"') do (
    echo Menghentikan proses server PID: %%a ...
    taskkill /F /PID %%a >nul 2>&1
    set FOUND=1
)

if "!FOUND!"=="1" (
    echo [SUKSES] Server berhasil dihentikan.
) else (
    echo [INFO] Server tidak sedang berjalan di port !PORT!.
)
