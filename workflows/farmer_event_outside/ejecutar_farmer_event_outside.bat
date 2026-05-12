@echo off
setlocal

for %%I in ("%~dp0..\..") do set "REPO_ROOT=%%~fI"
call "%REPO_ROOT%\deploy\run_prod.bat" farmer_event_outside
exit /b %ERRORLEVEL%
