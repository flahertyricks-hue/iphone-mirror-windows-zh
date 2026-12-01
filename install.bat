@echo off
chcp 65001 >nul
setlocal
rem iPhone 投屏安装脚本。
rem 在 %LOCALAPPDATA%\iPhoneMirror\venv 创建 Python 环境，安装依赖，
rem 并在桌面和开始菜单创建“iPhone 投屏”快捷方式。移动文件夹后请重新运行一次。

set "APPDIR=%~dp0"
if "%APPDIR:~-1%"=="\" set "APPDIR=%APPDIR:~0,-1%"
set "VENV=%LOCALAPPDATA%\iPhoneMirror\venv"

where python >nul 2>nul || (
  echo 没有找到 Python。请先安装 Python 3.11 或更高版本：https://www.python.org/downloads/
  echo 安装时请勾选“Add python.exe to PATH”，然后重新运行 install.bat。
  pause & exit /b 1
)
python -c "import sys; sys.exit(sys.version_info < (3, 11))" >nul 2>nul || (
  echo 需要 Python 3.11 或更高版本。请从 https://www.python.org/downloads/ 安装，
  echo 然后重新运行 install.bat。
  pause & exit /b 1
)

if not exist "%VENV%\Scripts\python.exe" (
  echo 正在创建 Python 环境：%VENV% ...
  python -m venv --without-pip "%VENV%" || (pause & exit /b 1)
)

echo 正在安装依赖，第一次可能需要几分钟...
python -m pip --python "%VENV%\Scripts\python.exe" install -q --upgrade pip -r "%APPDIR%\requirements.txt" || (pause & exit /b 1)

echo 正在创建快捷方式...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ws = New-Object -ComObject WScript.Shell;" ^
  "foreach ($dir in @([Environment]::GetFolderPath('Desktop'), (Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs'))) {" ^
  "  $s = $ws.CreateShortcut((Join-Path $dir 'iPhone 投屏.lnk'));" ^
  "  $s.TargetPath = Join-Path $env:VENV 'Scripts\pythonw.exe';" ^
  "  $s.Arguments = '-m iphone_mirror';" ^
  "  $s.WorkingDirectory = $env:APPDIR;" ^
  "  $s.IconLocation = Join-Path $env:APPDIR 'iphone_mirror\icon.ico';" ^
  "  $s.Description = '把 iPhone 画面投到 Windows';" ^
  "  $s.Save() }" || (
  echo 无法创建快捷方式。你仍然可以用 run.bat 启动。
  pause & exit /b 1
)

echo.
echo 安装完成。请从桌面或开始菜单启动“iPhone 投屏”。
pause
