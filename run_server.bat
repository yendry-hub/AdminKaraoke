@echo off
cd /d "%~dp0"
echo ================================================
echo   YenKaraoke Admin Panel - Local Server
echo ================================================
echo.
echo Starting server at http://localhost:8085
echo Press Ctrl+C to stop the server.
echo.

where php >nul 2>nul
if %errorlevel% equ 0 (
    start "" "http://localhost:8085"
    php -S localhost:8085
    goto :eof
)

where npx >nul 2>nul
if %errorlevel% equ 0 (
    start "" "http://localhost:8085"
    npx --yes http-server -p 8085 -c-1
    goto :eof
)

python -c "import http.server" >nul 2>nul
if %errorlevel% equ 0 (
    start "" "http://localhost:8085"
    python -m http.server 8085
    goto :eof
)

echo ERROR: Tidak ditemukan PHP, Node.js (npx), atau Python asli di PATH.
pause
