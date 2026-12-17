@echo off
chcp 65001 >nul
setlocal
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0adopt.ps1"
if errorlevel 1 (
    echo.
    echo [ERROR] Kurulum sirasinda bir hata olustu.
    pause
    exit /b 1
)
echo.
pause
