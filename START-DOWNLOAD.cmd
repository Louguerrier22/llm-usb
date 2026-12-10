@echo off
title LLM USB Download
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\download.ps1" %*
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\status.ps1"
echo.
echo Done (or stopped). Double-click this file again to resume.
pause
