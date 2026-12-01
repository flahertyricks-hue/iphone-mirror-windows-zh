@echo off
chcp 65001 >nul
rem 旧版 USB 键鼠控制辅助脚本（当前纯投屏版不使用）。
setlocal
set "PY=%~dp0.venv\Scripts\python.exe"
if not exist "%PY%" set "PY=%LOCALAPPDATA%\iPhoneMirror\venv\Scripts\python.exe"
if not exist "%PY%" (
  echo 还没有安装 iPhone 投屏，请先运行 install.bat。
  exit /b 1
)
pushd "%~dp0"
if "%~1"=="" (
  echo 当前版本只做投屏，键鼠控制没有启用。
  echo 如需调试旧版 USB 控制，请先安装 requirements-control.txt，再运行：control.bat doctor
) else (
  "%PY%" -m iphone_mirror.control %*
)
set "CODE=%ERRORLEVEL%"
popd
exit /b %CODE%
