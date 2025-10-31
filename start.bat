@echo off
REM EMI Calculator - Start Both Backend and Frontend (Windows)

echo 🚀 EMI Calculator Startup Script
echo ==================================
echo.

REM Check prerequisites
echo Checking prerequisites...

where python >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Python is not installed!
    echo Please install Python 3.8 or higher
    pause
    exit /b 1
)

where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Node.js is not installed!
    echo Please install Node.js 16 or higher
    pause
    exit /b 1
)

python --version
node --version
echo.

REM Setup backend if needed
if not exist "backend\venv312" (
    echo 📦 Setting up backend for the first time...
    cd backend
    call setup.bat
    cd ..
    echo.
)

REM Setup frontend if needed
if not exist "frontend\node_modules" (
    echo 📦 Setting up frontend for the first time...
    cd frontend
    call setup.bat
    cd ..
    echo.
)

echo ==================================
echo 🎯 Starting EMI Calculator Application
echo ==================================
echo.
echo This will open TWO command prompt windows:
echo   1️⃣  Backend API (http://localhost:8000)
echo   2️⃣  Frontend App (http://localhost:5173)
echo.
echo Press Ctrl+C in each window to stop the servers
echo.

REM Start backend in new window
start "EMI Calculator - Backend" cmd /k "cd /d %CD%\backend && run.bat"

REM Wait for backend to start
timeout /t 3 /nobreak >nul

REM Start frontend in new window
start "EMI Calculator - Frontend" cmd /k "cd /d %CD%\frontend && run.bat"

echo.
echo ✅ Backend and Frontend started in separate windows!
echo.
echo 📚 Backend API: http://localhost:8000
echo 📚 API Docs: http://localhost:8000/docs
echo 🌐 Frontend: http://localhost:5173
echo.
echo You can close this window.
echo.
pause

