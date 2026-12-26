@echo off
setlocal
cd /d "%~dp0"
title TERRA-NULL // ARCHIVE TERMINAL
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0terminal.ps1"
if errorlevel 1 (
  echo.
  echo The terminal stopped because of an error.
  pause
)
endlocal
