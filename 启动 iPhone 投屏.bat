@echo off
setlocal
cd /d "%~dp0"
start "" ".venv\Scripts\pythonw.exe" -m iphone_mirror
