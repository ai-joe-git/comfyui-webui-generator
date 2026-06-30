@echo off
setlocal enabledelayedexpansion

title ComfyUI HTML Generator v2.0 - 启动中...
color 0B

echo.
echo ================================================================
echo    🚀 ComfyUI HTML 生成器 v2.0
echo ================================================================
echo.

:: Check if virtual environment exists
if not exist "venv\Scripts\activate.bat" (
    color 0E
    echo ⚠️  未找到虚拟环境！
    echo.
    echo 请先运行 install.bat 以完成环境配置。
    echo.
    pause
    exit /b 1
)

:: Activate virtual environment
echo 📦 正在激活虚拟环境...
call venv\Scripts\activate.bat
if errorlevel 1 (
    color 0C
    echo ❌ 激活虚拟环境失败
    echo.
    echo 请重试运行 install.bat 或检查 Python 安装。
    echo.
    pause
    exit /b 1
)
echo ✅ 环境已激活
echo.

:: Check if main script exists
if not exist "workflow_to_html_generator.py" (
    color 0C
    echo ❌ 错误：未找到 workflow_to_html_generator.py！
    echo.
    echo 请确保仓库中包含以下文件：
    echo  - workflow_to_html_generator.py
    echo  - requirements.txt
    echo  - install.bat
    echo  - start.bat
    echo.
    pause
    exit /b 1
)

:: Check ComfyUI connection (optional)
echo 🔍 正在检测 ComfyUI 连接...
python -c "import requests; requests.get('http://127.0.0.1:8188/system_stats', timeout=2)" 2>nul
if errorlevel 1 (
    color 0E
    echo.
    echo ⚠️  警告：无法连接到 ComfyUI (http://127.0.0.1:8188)
    echo.
    echo 生成器仍可启动，但要使用以下功能需先运行 ComfyUI：
    echo  - 使用 API 检测加载工作流
    echo  - 使用动态下拉选项
    echo  - 测试生成的 HTML 文件
    echo.
    echo 💡 请在加载工作流前确保 ComfyUI 已启动！
    echo.
    timeout /t 3 >nul
)

:: Clear screen for clean start
cls
color 0B

echo ================================================================
echo    🚀 启动 ComfyUI HTML 生成器 v2.0
echo ================================================================
echo.
echo 📡 Web 界面将自动在浏览器中打开
echo.
echo 服务器信息：
echo  └─ 本地:   http://localhost:7860
echo  └─ 网络:   http://0.0.0.0:7860
echo.
echo 💡 小提示：
echo  - 确保 ComfyUI 在端口 8188 上运行
echo  - 按 Ctrl+C 停止服务器
echo  - 在终端查看日志与错误信息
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
    echo ❌ 应用已异常退出
    echo ================================================================
    echo.
    echo 常见问题与解决方法：
    echo.
    echo 1. 依赖缺失：
    echo    ^> 重新运行 install.bat
    echo.
    echo 2. 端口 7860 被占用：
    echo    ^> 关闭其他 Gradio 应用或修改脚本中的端口
    echo.
    echo 3. 导入错误：
    echo    ^> 确认已激活虚拟环境：venv\Scripts\activate.bat
    echo    ^> 重新安装依赖：pip install -r requirements.txt
    echo.
    echo 4. 未找到 Python：
    echo    ^> 将 Python 添加到系统 PATH
    echo    ^> 使用 “Add to PATH” 选项重新安装 Python
    echo.
    echo 📖 请检查上方日志以获得具体错误信息
    echo.
    pause
    exit /b 1
)

:: Clean exit
echo.
echo ================================================================
echo 👋 生成器已停止，谢谢使用！
echo ================================================================
echo.
pause
