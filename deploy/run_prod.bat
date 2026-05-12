@echo off
setlocal EnableExtensions EnableDelayedExpansion

set "KNIME_EXE=C:\Program Files\KNIME\knime.exe"
for %%I in ("%~dp0..") do set "REPO_ROOT=%%~fI"
set "ENV_FILE=%REPO_ROOT%\config\env.local.txt"
set "WORKFLOW_ID=%~1"
set "KNIME_WORKSPACE="
set "KNIME_LOG_DIR=%REPO_ROOT%\output\logs"

if "%WORKFLOW_ID%"=="" (
    echo Uso: deploy\run_prod.bat ^<workflow_id^>
    echo Ejemplos:
    echo   deploy\run_prod.bat farmer_event_outside
    exit /b 1
)

if exist "%ENV_FILE%" (
    for /f "usebackq tokens=1,* delims==" %%A in ("%ENV_FILE%") do (
        if /i "%%A"=="KNIME_WORKSPACE" set "KNIME_WORKSPACE=%%B"
        if /i "%%A"=="KNIME_LOG_DIR" set "KNIME_LOG_DIR=%%B"
    )
)
if "%KNIME_LOG_DIR%"=="" set "KNIME_LOG_DIR=%REPO_ROOT%\output\logs"

if not exist "%KNIME_LOG_DIR%" mkdir "%KNIME_LOG_DIR%" >nul 2>&1
set "LOG_FILE=%KNIME_LOG_DIR%\%WORKFLOW_ID%.log"

echo Ejecutando KNIME - modo batch - %WORKFLOW_ID% > "%LOG_FILE%"
echo ------------------------------------------------- >> "%LOG_FILE%"
echo Fecha: %date% %time% >> "%LOG_FILE%"
echo Usuario: >> "%LOG_FILE%"
whoami >> "%LOG_FILE%" 2>&1
echo. >> "%LOG_FILE%"
echo REPO_ROOT=%REPO_ROOT% >> "%LOG_FILE%"
echo ENV_FILE=%ENV_FILE% >> "%LOG_FILE%"
echo KNIME_EXE=%KNIME_EXE% >> "%LOG_FILE%"
echo WORKFLOW_ID=%WORKFLOW_ID% >> "%LOG_FILE%"
echo. >> "%LOG_FILE%"

echo Log: "%LOG_FILE%"

if not exist "%ENV_FILE%" (
    echo ERROR: No se encontro "%ENV_FILE%" >> "%LOG_FILE%"
    exit /b 9000
)

if "%KNIME_WORKSPACE%"=="" (
    echo ERROR: KNIME_WORKSPACE no esta definido en config\env.local.txt >> "%LOG_FILE%"
    exit /b 9001
)

if not exist "%KNIME_EXE%" (
    echo ERROR: No existe KNIME_EXE: "%KNIME_EXE%" >> "%LOG_FILE%"
    exit /b 9002
)

set "WORKFLOW_NAME_FILE=%REPO_ROOT%\workflows\%WORKFLOW_ID%\workflow.name"
if not exist "%WORKFLOW_NAME_FILE%" (
    echo ERROR: No existe "%WORKFLOW_NAME_FILE%" >> "%LOG_FILE%"
    exit /b 9003
)

set /p WORKFLOW_NAME=<"%WORKFLOW_NAME_FILE%"
set "WORKFLOW_DIR=%KNIME_WORKSPACE%\%WORKFLOW_NAME%"

echo WORKFLOW_NAME=%WORKFLOW_NAME% >> "%LOG_FILE%"
echo WORKFLOW_DIR=%WORKFLOW_DIR% >> "%LOG_FILE%"
echo. >> "%LOG_FILE%"

if not exist "%WORKFLOW_DIR%\workflow.knime" (
    echo ERROR: No se encontro workflow.knime en: "%WORKFLOW_DIR%" >> "%LOG_FILE%"
    echo Ejecuta primero: deploy.bat -WorkflowId %WORKFLOW_ID% >> "%LOG_FILE%"
    exit /b 9004
)

"%KNIME_EXE%" ^
  -consoleLog ^
  --launcher.suppressErrors ^
  -nosplash ^
  -nosave ^
  -reset ^
  -application org.knime.product.KNIME_BATCH_APPLICATION ^
  -workflowDir="%WORKFLOW_DIR%" >> "%LOG_FILE%" 2>&1

set "RC=%ERRORLEVEL%"

echo. >> "%LOG_FILE%"
echo ------------------------------------------------- >> "%LOG_FILE%"
echo Finalizado: %date% %time% >> "%LOG_FILE%"
echo ExitCode=%RC% >> "%LOG_FILE%"

exit /b %RC%
