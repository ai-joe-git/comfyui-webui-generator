@echo off
setlocal enabledelayedexpansion

title ComfyUI HTML Generator v2.0 - 安装
color 0B

echo.
echo ================================================================
echo    🚀 ComfyUI 工作流 转 HTML 生成器 v2.0
echo    专业级 HTML 界面生成器
echo ================================================================
echo.
echo 本安装程序将为您设置所需的所有内容...
echo.
pause

:: Check Python
echo.
echo [1/4] 正在检查 Python 安装...
python --version >nul 2>&1
if errorlevel 1 (
    color 0C
    echo.
    echo ❌ 错误：未检测到已安装的 Python，或未添加到 PATH！
    echo.
    echo 📥 请安装 Python 3.8 或更高版本：
    echo    https://www.python.org/downloads/
    echo.
    echo ⚠️  重要：安装时请勾选 “Add Python to PATH”
    echo.
    pause
    exit /b 1
)

echo ✅ Python found:
python --version
echo.

:: Check if requirements.txt exists
if not exist "requirements.txt" (
    echo 📝 正在创建 requirements.txt...
    (
        echo gradio^>=4.0.0
        echo requests^>=2.31.0
        echo colorama^>=0.4.6
        echo python-dotenv^>=1.0.0
    ) > requirements.txt
    echo ✅ 已创建 requirements.txt
)

:: Create virtual environment
echo [2/4] 正在创建虚拟环境...
if not exist "venv" (
    echo 📦 正在创建虚拟环境...
    python -m venv venv
    if errorlevel 1 (
        color 0C
        echo ❌ 创建虚拟环境失败
        echo.
        echo 请以管理员身份运行或检查 Python 安装
        pause
        exit /b 1
    )
    echo ✅ 已创建虚拟环境
) else (
    echo ✅ 虚拟环境已存在
)
echo.

:: Activate and install
echo [3/4] 正在激活环境并升级 pip...
call venv\Scripts\activate.bat
if errorlevel 1 (
    color 0C
    echo ❌ 激活虚拟环境失败
    pause
    exit /b 1
)

python -m pip install --upgrade pip --quiet
echo ✅ pip 已升级
echo.

echo [4/4] 正在安装依赖包...
echo 这可能需要一些时间，请稍候...
echo.

pip install -r requirements.txt
if errorlevel 1 (
    color 0C
    echo.
    echo ❌ 安装失败！
    echo.
    echo 常见修复方法：
    echo  - 以管理员身份运行
    echo  - 检查网络连接
    echo  - 尝试：pip install --upgrade pip
    echo  - 删除 venv 文件夹后重新运行 install.bat
    echo.
    pause
    exit /b 1
)

:: Create config file if not exists
if not exist "config.json" (
    echo.
    echo 📝 正在创建默认 config.json...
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
    echo ✅ 已创建 config.json
)

:: Create examples folder
if not exist "examples" mkdir examples
if not exist "output" mkdir output

:: 安装完成
color 0A
echo.
echo ================================================================
echo ✅ 安装完成！
echo ================================================================
echo.
echo 📂 项目结构：
echo    ├── workflow_to_html_generator.py  [主程序]
echo    ├── requirements.txt                [依赖]
echo    ├── config.json                     [配置]
echo    ├── venv\                          [虚拟环境]
echo    ├── examples\                      [示例工作流]
echo    └── output\                        [生成的 HTML 文件]
echo.
echo 🚀 启动生成器：运行以下命令
echo    start.bat
echo.
echo 💡 或手动操作：
echo    1. venv\Scripts\activate.bat
echo    2. python workflow_to_html_generator.py
echo.
echo ================================================================
echo 📖 需要帮助？查看 README.md 或访问我们的 GitHub
echo ================================================================
echo.
pause
