@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "SCRIPT=%~dp0run_a5_apx_rex2_probe.ps1"
if not exist "%SCRIPT%" (
  echo A5-PowerShell-Skript fehlt: "%SCRIPT%"
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
exit /b %errorlevel%
