@echo off
title LLM USB Rig Launcher
cd /d "%~dp0"
echo Pick a preset:
echo   1. Rig 1 - 6x RTX 3070 Ti (48 GB VRAM) - Qwen4 35B-A3B
echo   2. Rig 2 - 6x RTX 3080 Ti (72 GB VRAM) - Qwen3.5 122B
echo   3. Single GPU (8-12 GB VRAM)           - Qwopus3.5 9B v2 (Opus Distill)
choice /c 123 /n /m "Select [1/2/3]: "
if errorlevel 4 exit /b 1
if errorlevel 3 (set RIG=single) else if errorlevel 2 (set RIG=3080ti) else if errorlevel 1 (set RIG=3070ti) else exit /b 1
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\run-rig.ps1" -Rig %RIG%
pause
