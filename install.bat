@echo off
setlocal enabledelayedexpansion

title ComfyUI HTML Generator v2.0 - Installation
color 0B

echo.
echo ================================================================
echo    🚀 ComfyUI Workflow to HTML Generator v2.0
echo    Professional HTML Interface Creator
echo ================================================================
echo.
echo This installer will set up everything you need...
echo.
pause

:: Check Python
echo.
echo [1/4] Checking Python installation...
python --version >nul 2>&1
if errorlevel 1 (
    color 0C
    echo.
    echo ❌ ERROR: Python is not installed or not in PATH!
    echo.
    echo 📥 Please install Python 3.8 or higher from:
    echo    https://www.python.org/downloads/
    echo.
    echo ⚠️  IMPORTANT: Check "Add Python to PATH" during installation!
    echo.
    pause
    exit /b 1
)

echo ✅ Python found:
python --version
echo.

:: Check if requirements.txt exists
if not exist "requirements.txt" (
    echo 📝 Creating requirements.txt...
    (
        echo gradio^>=4.0.0
        echo requests^>=2.31.0
        echo colorama^>=0.4.6
        echo python-dotenv^>=1.0.0
    ) > requirements.txt
    echo ✅ requirements.txt created
)

:: Create virtual environment
echo [2/4] Setting up virtual environment...
if not exist "venv" (
    echo 📦 Creating virtual environment...
    python -m venv venv
    if errorlevel 1 (
        color 0C
        echo ❌ Failed to create virtual environment
        echo.
        echo Try running as Administrator or check Python installation
        pause
        exit /b 1
    )
    echo ✅ Virtual environment created
) else (
    echo ✅ Virtual environment already exists
)
echo.

:: Activate and install
echo [3/4] Activating environment and upgrading pip...
call venv\Scripts\activate.bat
if errorlevel 1 (
    color 0C
    echo ❌ Failed to activate virtual environment
    pause
    exit /b 1
)

python -m pip install --upgrade pip --quiet
echo ✅ Pip upgraded
echo.

echo [4/4] Installing required packages...
echo This may take a minute...
echo.

pip install -r requirements.txt
if errorlevel 1 (
    color 0C
    echo.
    echo ❌ Installation failed!
    echo.
    echo Common fixes:
    echo  - Run as Administrator
    echo  - Check your internet connection
    echo  - Try: pip install --upgrade pip
    echo  - Delete venv folder and run install.bat again
    echo.
    pause
    exit /b 1
)

:: Create config file if not exists
if not exist "config.json" (
    echo.
    echo 📝 Creating default config.json...
    (
        echo {
        echo   "server_url": "http://127.0.0.1:8188",
        echo   "output_path": "output",
        echo   "default_features": [
        echo     "Dark Mode",
        echo     "Preset System",
        echo     "Enhanced Gallery",
        echo     "Progress Tracking",
        echo     "Tooltips",
        echo     "Keyboard Shortcuts",
        echo     "Auto-save Parameters",
        echo     "Batch Generation"
        echo   ]
        echo }
    ) > config.json
    echo ✅ config.json created
)

:: Create examples folder
if not exist "examples" mkdir examples
if not exist "output" mkdir output

:: Success!
color 0A
echo.
echo ================================================================
echo ✅ INSTALLATION COMPLETE!
echo ================================================================
echo.
echo 📂 Project structure:
echo    ├── workflow_to_html_generator.py  [Main application]
echo    ├── requirements.txt                [Dependencies]
echo    ├── config.json                     [Configuration]
echo    ├── venv\                          [Virtual environment]
echo    ├── examples\                      [Example workflows]
echo    └── output\                        [Generated HTML files]
echo.
echo 🚀 To start the generator, run:
echo    start.bat
echo.
echo 💡 Or manually:
echo    1. venv\Scripts\activate.bat
echo    2. python workflow_to_html_generator.py
echo.
echo ================================================================
echo 📖 Need help? Check README.md or visit our GitHub!
echo ================================================================
echo.
pause
