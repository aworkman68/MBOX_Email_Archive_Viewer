@echo off
cd /d "%~dp0"
if exist ".venv\Scripts\python.exe" (
    ".venv\Scripts\python.exe" mbox_viewer.py
) else (
    python mbox_viewer.py
)
if errorlevel 1 pause
