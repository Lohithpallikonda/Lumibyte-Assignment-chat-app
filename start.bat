@echo off
echo Starting InsightBot Chat Application...
echo.
echo Opening two terminals:
echo 1. Backend server (port 3001)
echo 2. Frontend dev server (port 3002)
echo.

REM Start backend in new window
start "InsightBot Backend" cmd /k "cd backend && npm install && npm start"

REM Wait a bit for backend to start
timeout /t 3 /nobreak

REM Start frontend in new window
start "InsightBot Frontend" cmd /k "cd frontend && npm install && set PORT=3002 && npm start"

echo.
echo Both servers are starting...
echo Backend: http://localhost:3001
echo Frontend: http://localhost:3002
echo.
