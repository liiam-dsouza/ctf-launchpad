#!/usr/bin/env bash
set -e

echo "🚀 Setting up Kali CTF Docker environment..."

# Check Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker not installed. Install Docker first."
    exit 1
fi

# Check docker compose
if ! docker compose version &> /dev/null; then
    echo "❌ Docker Compose not available."
    exit 1
fi

# Create shared folder
[ ! -d "./shared" ] && mkdir shared && echo "📁 Created shared folder" || echo "📁 Shared folder exists"

# Build image
echo "🔨 Building Docker image..."
docker compose build

# Start container
echo "▶️ Starting container..."
docker compose up -d

# Attach to container
echo "💻 Dropping into Kali container..."
docker exec -it kali-ctf bash