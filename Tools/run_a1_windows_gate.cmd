@echo off
setlocal EnableExtensions DisableDelayedExpansion
for %%I in ("%~dp0..") do set "ROOT=%%~fI"
set "OUT=%ROOT%\build\A1Gate"
set "TEST=%ROOT%\Bin\Win64\Debug\Tests\NativeAsmDUnitXTests.exe"
set "ORACLE=%ROOT%\Bin\Win64\Release\Tools\NativeAsmDecoderOracle.exe"
set "CORPUS=%ROOT%\Tools\decoder_oracle_corpus.tsv"
if not "%~1"=="" if /i not "%~1"=="--run-existing" goto :usage
if not "%~2"=="" goto :usage
if not exist "%OUT%" mkdir "%OUT%"
if errorlevel 1 exit /b 1
pushd "%ROOT%"
if errorlevel 1 exit /b 1
if not exist "%TEST%" goto :missing_test
if not exist "%ORACLE%" goto :missing_oracle
if not exist "%CORPUS%" goto :missing_corpus
set "GATE_FAILED=0"
echo [1/3] Vorhandene Win64 Debug DUnitX-EXE starten
set "NATIVEASM_EVEX_RUNTIME=1"
"%TEST%" >"%OUT%\dunitx_run.log" 2>&1
set "TEST_RC=%ERRORLEVEL%"
set "NATIVEASM_EVEX_RUNTIME="
if not "%TEST_RC%"=="0" goto :test_failed
call :check_dunitx
if errorlevel 1 set "GATE_FAILED=1"
echo [2/3] Vorhandene Win64 Release Oracle-EXE: Operand-Selbsttest
"%ORACLE%" --selftest-operands >"%OUT%\oracle_selftest.log" 2>&1
if errorlevel 1 goto :selftest_failed
call :check_selftest
if errorlevel 1 set "GATE_FAILED=1"
echo [3/3] Vorhandene Win64 Release Oracle-EXE: kanonischen Korpus pruefen
findstr /c:"|x86_32_a2|" "%CORPUS%" >nul
if errorlevel 1 call :old_corpus
if errorlevel 1 set "GATE_FAILED=1"
"%ORACLE%" --corpus="%CORPUS%" --mode=both --log-filter=diagnostic --maxlog=1000 --log="%OUT%\oracle_diagnostics.tsv" >"%OUT%\oracle_run.log" 2>&1
if errorlevel 1 goto :oracle_failed
call :check_oracle
if errorlevel 1 set "GATE_FAILED=1"
if not "%GATE_FAILED%"=="0" goto :counts_failed
echo Disassembler gate passed: 2071 DUnitX, 54 Oracle self-tests and 39753 Oracle cases.
echo Only existing EXEs were run. No build, clean or rebuild.
echo Logs: "%OUT%"
popd
exit /b 0
:check_dunitx
findstr /r /c:"^Tests Found *: 2071$" "%OUT%\dunitx_run.log" >nul
if errorlevel 1 goto :old_dunitx
findstr /r /c:"^Tests Passed *: 2071$" "%OUT%\dunitx_run.log" >nul
if errorlevel 1 goto :old_dunitx
findstr /r /c:"^Tests Ignored *: 0$" "%OUT%\dunitx_run.log" >nul
if errorlevel 1 goto :old_dunitx
findstr /r /c:"^Tests Leaked *: 0$" "%OUT%\dunitx_run.log" >nul
if errorlevel 1 goto :old_dunitx
findstr /r /c:"^Tests Failed *: 0$" "%OUT%\dunitx_run.log" >nul
if errorlevel 1 goto :old_dunitx
findstr /r /c:"^Tests Errored *: 0$" "%OUT%\dunitx_run.log" >nul
if errorlevel 1 goto :old_dunitx
exit /b 0
:old_dunitx
echo DUnitX target not met: expected 2071 found, 2071 passed, 0 failures.
echo Build Tests\NativeAsmDUnitXTests.dproj in the Delphi IDE as Win64 Debug.
echo Details: "%OUT%\dunitx_run.log"
exit /b 1
:check_selftest
findstr /c:"Operand canonicalization self-test: 15 passed" "%OUT%\oracle_selftest.log" >nul
if errorlevel 1 goto :old_selftest
findstr /c:"Oracle log filter self-test: 14 passed" "%OUT%\oracle_selftest.log" >nul
if errorlevel 1 goto :old_selftest
findstr /c:"Prefix mnemonic self-test: 7 passed" "%OUT%\oracle_selftest.log" >nul
if errorlevel 1 goto :old_selftest
findstr /c:"Semantic alias self-test: 18 passed" "%OUT%\oracle_selftest.log" >nul
if errorlevel 1 goto :old_selftest
exit /b 0
:old_selftest
echo Oracle self-test target not met: expected 15+14+7+18. See "%OUT%\oracle_selftest.log"
exit /b 1
:old_corpus
echo Der aktuelle Oracle-Korpus enthaelt keine x86_32_a2-Familie. Das A2-Kanonisierungs-Delta fehlt im Projektordner.
exit /b 1
:check_oracle
findstr /r /c:"^x86-32 cases=20028 " "%OUT%\oracle_run.log" >nul
if errorlevel 1 goto :old_oracle
findstr /r /c:"^x86-64 cases=19725 " "%OUT%\oracle_run.log" >nul
if errorlevel 1 goto :old_oracle
findstr /c:"native_expectations: pass=20028 fail=0" "%OUT%\oracle_run.log" >nul
if errorlevel 1 goto :old_oracle
findstr /c:"native_expectations: pass=19725 fail=0" "%OUT%\oracle_run.log" >nul
if errorlevel 1 goto :old_oracle
findstr /c:"Exit code: 0" "%OUT%\oracle_run.log" >nul
if errorlevel 1 goto :old_oracle
exit /b 0
:old_oracle
echo Oracle target not met: expected x86-32 20028 and x86-64 19725, both without failures.
echo Check that Tools\decoder_oracle_corpus.tsv is up to date.
echo Details: "%OUT%\oracle_run.log"
exit /b 1
:counts_failed
echo Disassembler check incomplete. Outdated EXEs can pass without running the current tests.
echo Logs: "%OUT%"
goto :failed
:usage
echo Verwendung: %~nx0 [--run-existing]
echo This script never builds. Build the Debug DUnitX project in the Delphi IDE.
exit /b 1
:missing_test
echo DUnitX-EXE fehlt: "%TEST%"
echo Tests/NativeAsmDUnitXTests.dproj must be built in the Delphi IDE as Win64 Debug.
goto :failed
:missing_oracle
echo Oracle-EXE fehlt: "%ORACLE%"
echo Tools/NativeAsmDecoderOracle.dproj must be built in the Delphi IDE as Win64 Release.
goto :failed
:missing_corpus
echo Kanonischer Oracle-Korpus fehlt: "%CORPUS%"
goto :failed
:test_failed
echo DUnitX failed, exit code %TEST_RC%. Siehe "%OUT%\dunitx_run.log"
goto :failed
:selftest_failed
echo Oracle self-test failed. See "%OUT%\oracle_selftest.log"
goto :failed
:oracle_failed
echo Oracle corpus failed. See "%OUT%\oracle_run.log"
:failed
popd
exit /b 1
