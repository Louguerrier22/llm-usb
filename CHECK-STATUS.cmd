@echo off
title LLM USB Status
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\status.ps1"
pause
