# InsightBot - PowerShell Startup Script
# Starts both backend and frontend servers in separate windows

Write-Host "Starting InsightBot Chat Application..." -ForegroundColor Green
Write-Host ""
Write-Host "Launching:" -ForegroundColor Cyan
Write-Host "1. Backend server on port 3001" -ForegroundColor Yellow
Write-Host "2. Frontend dev server on port 3002" -ForegroundColor Yellow
Write-Host ""

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

# Start backend
Write-Host "Starting backend..." -ForegroundColor Cyan
Start-Process -WindowStyle Normal `
    -FilePath "powershell.exe" `
    -ArgumentList "-NoExit", "-Command", "cd '$projectRoot\backend'; npm install; npm start"

# Wait for backend to start
Start-Sleep -Seconds 3

# Start frontend
Write-Host "Starting frontend..." -ForegroundColor Cyan
Start-Process -WindowStyle Normal `
    -FilePath "powershell.exe" `
    -ArgumentList "-NoExit", "-Command", "cd '$projectRoot\frontend'; npm install; \$env:PORT=3002; npm start"

Write-Host ""
Write-Host "Application started!" -ForegroundColor Green
Write-Host "Backend:  http://localhost:3001" -ForegroundColor Cyan
Write-Host "Frontend: http://localhost:3002" -ForegroundColor Cyan
Write-Host ""
Write-Host "Open your browser and navigate to http://localhost:3002" -ForegroundColor Yellow
