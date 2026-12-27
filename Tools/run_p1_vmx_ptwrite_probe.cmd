@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "SCRIPT=%~dp0run_p1_vmx_ptwrite_probe.ps1"
if not exist "%SCRIPT%" (
  echo P1 PowerShell script missing: "%SCRIPT%"
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
exit /b %errorlevel%
