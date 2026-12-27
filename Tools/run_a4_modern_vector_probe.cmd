@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "SCRIPT=%~dp0run_a4_modern_vector_probe.ps1"
if not exist "%SCRIPT%" (
  echo A4-PowerShell-Skript fehlt: "%SCRIPT%"
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
exit /b %errorlevel%
