@echo off
setlocal

start "MindMate Backend" /D "%~dp0backend" "%~dp0backend\.venv\Scripts\python.exe" -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
start "MindMate Frontend" /D "%~dp0frontend" npm.cmd run dev -- --host 127.0.0.1 --port 5173 --strictPort

timeout /t 3 /nobreak >nul
start "" "http://127.0.0.1:5173"
