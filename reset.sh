#!/usr/bin/env bash
set -e

echo "🔥 Resetting Kali container..."
docker compose down -v
docker compose build --no-cache
docker compose up -d

echo "💻 Ready! Attaching..."
docker exec -it kali-ctf bash