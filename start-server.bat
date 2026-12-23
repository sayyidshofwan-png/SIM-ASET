@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ==================================================
=   SIM-ASET - Server Lokal (http://localhost:8080)
=   Tekan Ctrl+C untuk menghentikan server.
==================================================
where python >nul 2>nul
if errorlevel 1 (
    echo.
    echo Python tidak ditemukan di komputer ini.
    echo Alternatif dengan Node.js:
    echo   1. Buka folder ini di Terminal
    echo   2. Jalankan: npx serve .
    echo.
    pause
    exit /b
)
start "" "http://localhost:8080"
python -m http.server 8080
pause
