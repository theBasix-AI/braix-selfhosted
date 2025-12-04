# Braix Platform - Installation Script for VPS/VM (PowerShell)
# This script helps you install Braix on your VPS or VM

Write-Host "🚀 Braix Platform Installation Script" -ForegroundColor Cyan
Write-Host ""

# Check Docker
try {
    docker --version | Out-Null
    Write-Host "✅ Docker is installed" -ForegroundColor Green
} catch {
    Write-Host "❌ Docker is not installed. Please install Docker first." -ForegroundColor Red
    Write-Host "   Visit: https://docs.docker.com/get-docker/" -ForegroundColor Yellow
    exit 1
}

# Check Docker Compose
try {
    docker compose version | Out-Null
    Write-Host "✅ Docker Compose is installed" -ForegroundColor Green
} catch {
    Write-Host "❌ Docker Compose is not installed. Please install Docker Compose first." -ForegroundColor Red
    Write-Host "   Visit: https://docs.docker.com/compose/install/" -ForegroundColor Yellow
    exit 1
}

# Copy environment file
if (-not (Test-Path .env)) {
    Write-Host "📋 Creating .env file from template..." -ForegroundColor Cyan
    Copy-Item env\.env.example .env
    Write-Host "⚠️  Please edit .env file and set your passwords and secrets!" -ForegroundColor Yellow
    Write-Host "   Use: notepad .env  or  code .env" -ForegroundColor Yellow
    Read-Host "Press Enter after you've configured .env file"
} else {
    Write-Host "✅ .env file already exists" -ForegroundColor Green
}

# Check for placeholder secrets
if (Select-String -Path .env -Pattern "CHANGE_THIS" -Quiet) {
    Write-Host "⚠️  You still have placeholder values in .env!" -ForegroundColor Yellow
    Write-Host "   Please generate strong secrets:" -ForegroundColor Yellow
    Write-Host "   openssl rand -hex 32" -ForegroundColor Cyan
    Read-Host "Press Enter to continue anyway (NOT RECOMMENDED)"
}

# Start services
Write-Host ""
Write-Host "🚀 Starting Braix Platform..." -ForegroundColor Cyan
docker compose -f docker-compose.vps.yml up -d

Write-Host ""
Write-Host "⏳ Waiting for services to start..." -ForegroundColor Cyan
Start-Sleep -Seconds 10

# Check service status
Write-Host ""
Write-Host "📊 Service Status:" -ForegroundColor Cyan
docker compose -f docker-compose.vps.yml ps

Write-Host ""
Write-Host "✅ Installation complete!" -ForegroundColor Green
Write-Host ""
Write-Host "🌐 Access Braix Dashboard at: http://YOUR_SERVER_IP:8081" -ForegroundColor Cyan
Write-Host "📚 API Documentation at: http://YOUR_SERVER_IP:8080/docs" -ForegroundColor Cyan
Write-Host ""
Write-Host "📖 For more information, see README.md" -ForegroundColor Cyan
