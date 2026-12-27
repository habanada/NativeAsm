@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "SCRIPT=%~dp0run_a2_probe.ps1"
if not exist "%SCRIPT%" (
  echo A2 PowerShell script missing: "%SCRIPT%"
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
exit /b %errorlevel%
