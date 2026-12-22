@echo off
chcp 65001 >nul
cd /d "%~dp0"
set PORT=8123
where py >nul 2>nul
if %errorlevel%==0 (
  start "" /b py -3 -m http.server %PORT%
  goto open
)
where python >nul 2>nul
if %errorlevel%==0 (
  start "" /b python -m http.server %PORT%
  goto open
)
echo [ERROR] Python not found. Install Python 3, or use: npx http-server -p 8123
pause
exit /b 1
:open
timeout /t 2 >nul
start "" http://localhost:%PORT%/
echo Server: http://localhost:%PORT%/   (close this window to stop)
pause >nul