@echo off
chcp 65001 >nul
cd /d "%~dp0"
title zword - reverse engineering engine for agents

set "ZDIR=D:\GtHbProj\zword-便携�?
set "ZEXE=%ZDIR%\zword.exe"
set "ZMCP=%ZDIR%\zword-mcp.exe"

echo ============================================================
echo  zword (reverse engineering engine for AI agents)
echo  source  : %~dp0
echo  portable: %ZDIR%
if exist "%ZEXE%" (
    for /f "delims=" %%v in ('"%ZEXE%" --version 2^>nul') do echo  version : %%v
) else (
    echo  version : engine NOT FOUND - portable dir deleted 2026-12-22, need cargo build
)
echo  store   : %USERPROFILE%\zword\store
echo ============================================================
echo  [1] inspect a file           [2] decompile by address/name
echo  [3] list PE imports          [4] open docs folder
echo  [5] MCP setup (print only)   [0] exit
echo ============================================================
set /p CHOICE=choose:

if "%CHOICE%"=="0" exit /b 0
if "%CHOICE%"=="1" goto :inspect
if "%CHOICE%"=="2" goto :decompile
if "%CHOICE%"=="3" goto :imports
if "%CHOICE%"=="4" start "" explorer "%ZDIR%\docs"
if "%CHOICE%"=="5" "%ZMCP%" setup --print
pause
exit /b 0

:inspect
set /p FILE=path to file:
"%ZEXE%" inspect "%FILE%"
pause
exit /b 0

:decompile
set /p FILE=path to file:
set /p FUNC=function name or 0xADDRESS:
"%ZEXE%" decompile "%FILE%" %FUNC% --budget-ms 60000
pause
exit /b 0

:imports
set /p FILE=path to file:
"%ZEXE%" pe-imports "%FILE%"
pause
exit /b 0