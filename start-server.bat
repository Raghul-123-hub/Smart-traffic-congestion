@echo off
REM Smart Traffic Control System - Setup Script for Windows
REM This script installs dependencies and starts the server

echo ========================================
echo Smart Traffic Control System - Setup
echo ========================================
echo.

REM Change to backend directory
cd backend

REM Check if node_modules exists
if not exist "node_modules" (
    echo Installing backend dependencies...
    call npm install
    if errorlevel 1 (
        echo Error installing dependencies!
        pause
        exit /b 1
    )
    echo Dependencies installed successfully!
) else (
    echo Dependencies already installed
)

echo.
echo ========================================
echo Starting Smart Traffic Control Server
echo ========================================
echo.
echo Server will start on http://localhost:5000
echo.
echo Open your browser and go to: http://localhost:5000
echo.
echo Press Ctrl+C to stop the server
echo.

npm start

pause
