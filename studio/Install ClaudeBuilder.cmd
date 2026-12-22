@echo off
rem Double-click me. I start install.ps1, which is beside me and can be read with any editor.
title ClaudeBuilder
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
echo.
pause
