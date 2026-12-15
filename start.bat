@echo off
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "boost.ps1"
pause
