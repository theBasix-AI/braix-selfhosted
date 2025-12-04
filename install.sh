#!/bin/bash
# Braix Platform - Installation Script for VPS/VM
# This script helps you install Braix on your VPS or VM

set -e

echo "🚀 Braix Platform Installation Script"
echo ""

# Check Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    echo "   Visit: https://docs.docker.com/get-docker/"
    exit 1
fi

# Check Docker Compose
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    echo "   Visit: https://docs.docker.com/compose/install/"
    exit 1
fi

echo "✅ Docker and Docker Compose are installed"
echo ""

# Copy environment file
if [ ! -f .env ]; then
    echo "📋 Creating .env file from template..."
    cp env/.env.example .env
    echo "⚠️  Please edit .env file and set your passwords and secrets!"
    echo "   Use: nano .env  or  vim .env"
    read -p "Press Enter after you've configured .env file..."
else
    echo "✅ .env file already exists"
fi

# Generate secrets if needed
echo ""
echo "🔐 Checking secrets in .env..."
if grep -q "CHANGE_THIS" .env; then
    echo "⚠️  You still have placeholder values in .env!"
    echo "   Please generate strong secrets:"
    echo "   openssl rand -hex 32"
    read -p "Press Enter to continue anyway (NOT RECOMMENDED)..."
fi

# Start services
echo ""
echo "🚀 Starting Braix Platform..."
docker compose -f docker-compose.vps.yml up -d

echo ""
echo "⏳ Waiting for services to start..."
sleep 10

# Check service status
echo ""
echo "📊 Service Status:"
docker compose -f docker-compose.vps.yml ps

echo ""
echo "✅ Installation complete!"
echo ""
echo "🌐 Access Braix Dashboard at: http://YOUR_SERVER_IP:8081"
echo "📚 API Documentation at: http://YOUR_SERVER_IP:8080/docs"
echo ""
echo "📖 For more information, see README.md"
