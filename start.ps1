# Fixnow AI Smart Service Assistant - Local Launcher
$root = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "Ensuring frontend production build exists (avoids Vite dev '#' path bug on Windows)..." -ForegroundColor Yellow
Push-Location "$root\frontend"
if (-not (Test-Path "dist\index.html")) {
    npm run build
}
Pop-Location

Write-Host "Starting Fixnow AI (FastAPI + React UI on http://127.0.0.1:8000)..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$root\backend'; python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000"

Start-Sleep -Seconds 2
Write-Host ""
Write-Host "Fixnow AI is running!" -ForegroundColor Green
Write-Host "  Web App  : http://127.0.0.1:8000/"
Write-Host "  API Docs : http://127.0.0.1:8000/docs"
Write-Host ""
Write-Host "Opening http://127.0.0.1:8000/ in your default browser..." -ForegroundColor Gray
Start-Process "http://127.0.0.1:8000/"
