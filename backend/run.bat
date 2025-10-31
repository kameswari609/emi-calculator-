@echo off
REM EMI Calculator Backend Run Script (Windows)

echo 🚀 Starting EMI Calculator Backend...

REM Check if virtual environment exists
if not exist "venv312" (
    echo ❌ Virtual environment not found!
    echo Please run setup.bat first
    pause
    exit /b 1
)

REM Activate virtual environment
call venv312\Scripts\activate.bat

REM Start the server
echo 🌐 Starting FastAPI server on http://localhost:8000
echo 📚 API Documentation available at http://localhost:8000/docs
echo.
echo Press Ctrl+C to stop the server
echo.

uvicorn main:app --reload

