@echo off
setlocal enabledelayedexpansion

title ComfyUI HTML Generator v2.0 - Starting...
color 0B

echo.
echo ================================================================
echo    🚀 ComfyUI HTML Generator v2.0
echo ================================================================
echo.

:: Check if virtual environment exists
if not exist "venv\Scripts\activate.bat" (
    color 0E
    echo ⚠️  Virtual environment not found!
    echo.
    echo Please run install.bat first to set up the environment.
    echo.
    pause
    exit /b 1
)

:: Activate virtual environment
echo 📦 Activating virtual environment...
call venv\Scripts\activate.bat
if errorlevel 1 (
    color 0C
    echo ❌ Failed to activate virtual environment
    echo.
    echo Try running install.bat again or check Python installation.
    echo.
    pause
    exit /b 1
)
echo ✅ Environment activated
echo.

:: Check if main script exists
if not exist "workflow_to_html_generator.py" (
    color 0C
    echo ❌ ERROR: workflow_to_html_generator.py not found!
    echo.
    echo Make sure you have all files from the repository:
    echo  - workflow_to_html_generator.py
    echo  - requirements.txt
    echo  - install.bat
    echo  - start.bat
    echo.
    pause
    exit /b 1
)

:: Check ComfyUI connection (optional)
echo 🔍 Checking ComfyUI connection...
python -c "import requests; requests.get('http://127.0.0.1:8188/system_stats', timeout=2)" 2>nul
if errorlevel 1 (
    color 0E
    echo.
    echo ⚠️  WARNING: Could not connect to ComfyUI at http://127.0.0.1:8188
    echo.
    echo The generator will still start, but you need ComfyUI running to:
    echo  - Load workflows with API detection
    echo  - Use dynamic dropdown options
    echo  - Test generated HTML files
    echo.
    echo 💡 Make sure ComfyUI is running before loading workflows!
    echo.
    timeout /t 3 >nul
)

:: Clear screen for clean start
cls
color 0B

echo ================================================================
echo    🚀 Starting ComfyUI HTML Generator v2.0
echo ================================================================
echo.
echo 📡 The web interface will open automatically in your browser
echo.
echo Server details:
echo  └─ Local:   http://localhost:7860
echo  └─ Network: http://0.0.0.0:7860
echo.
echo 💡 Tips:
echo  - Make sure ComfyUI is running on port 8188
echo  - Press Ctrl+C to stop the server
echo  - Check terminal for logs and errors
echo.
echo ================================================================
echo.

:: Start the application
python workflow_to_html_generator.py

:: Handle exit
if errorlevel 1 (
    color 0C
    echo.
    echo ================================================================
    echo ❌ Application exited with an error
    echo ================================================================
    echo.
    echo Common issues and fixes:
    echo.
    echo 1. Missing dependencies:
    echo    ^> Run install.bat again
    echo.
    echo 2. Port 7860 already in use:
    echo    ^> Close other Gradio apps or change port in the script
    echo.
    echo 3. Import errors:
    echo    ^> Make sure venv is activated: venv\Scripts\activate.bat
    echo    ^> Reinstall packages: pip install -r requirements.txt
    echo.
    echo 4. Python not found:
    echo    ^> Add Python to system PATH
    echo    ^> Reinstall Python with "Add to PATH" option
    echo.
    echo 📖 Check the log above for specific error messages
    echo.
    pause
    exit /b 1
)

:: Clean exit
echo.
echo ================================================================
echo 👋 Generator stopped. Thanks for using!
echo ================================================================
echo.
pause
