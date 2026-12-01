@echo off
chcp 65001 >nul
rem 启动 iPhone 投屏，不显示控制台窗口。首次使用请先运行 install.bat。
pushd "%~dp0"
if exist "%~dp0.venv\Scripts\pythonw.exe" (
  start "" "%~dp0.venv\Scripts\pythonw.exe" -m iphone_mirror
  popd
  exit /b 0
)
if not exist "%LOCALAPPDATA%\iPhoneMirror\venv\Scripts\pythonw.exe" (
  echo 还没有安装 iPhone 投屏，请先运行 install.bat。
  popd
  pause
  exit /b 1
)
start "" "%LOCALAPPDATA%\iPhoneMirror\venv\Scripts\pythonw.exe" -m iphone_mirror
popd
