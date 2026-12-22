@echo off
rem Double-click to run Mind maps on this computer. Close this window to stop.
cd /d "%~dp0"
title Mind maps - http://localhost:8000
set "PY="
where py >nul 2>nul && set "PY=py -3"
if not defined PY where python >nul 2>nul && set "PY=python"
if not defined PY (
  echo Python was not found. Install it from https://www.python.org/downloads/ and run this again.
  pause
  exit /b 1
)
start "" /b cmd /c "timeout /t 2 /nobreak >nul & start http://localhost:8000"
echo Mind maps is running at http://localhost:8000
echo Close this window to stop it.
%PY% -m http.server 8000 --bind 127.0.0.1
if errorlevel 1 pause
