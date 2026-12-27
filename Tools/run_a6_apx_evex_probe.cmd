@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "SCRIPT=%~dp0run_a6_apx_evex_probe.ps1"
if not exist "%SCRIPT%" (
  echo A6 PowerShell script missing: "%SCRIPT%"
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
exit /b %errorlevel%
