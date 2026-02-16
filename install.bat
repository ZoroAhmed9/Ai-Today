@echo off
echo ===================================
echo   Spline 3D Scene - Installation
echo ===================================
echo.

echo Installing dependencies...
echo.
call npm install

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ===================================
    echo   Installation Complete!
    echo ===================================
    echo.
    echo To start the development server:
    echo   npm run dev
    echo.
    echo Then open: http://localhost:3000
    echo.
) else (
    echo.
    echo ===================================
    echo   Installation Failed!
    echo ===================================
    echo.
    echo Please check your Node.js installation
    echo and try running: npm install
    echo.
)

pause

