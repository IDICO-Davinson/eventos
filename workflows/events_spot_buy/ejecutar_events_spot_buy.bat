@echo off
setlocal

for %%I in ("%~dp0..\..") do set "REPO_ROOT=%%~fI"
call "%REPO_ROOT%\deploy\run_prod.bat" events_spot_buy
exit /b %ERRORLEVEL%
