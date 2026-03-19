#!/usr/bin/env bash
set -e

CONTAINER_NAME="kali-ctf"

# Check container existence
if [ "$(docker ps -aq -f name=$CONTAINER_NAME)" ]; then
    # Start if stopped
    if [ ! "$(docker ps -q -f name=$CONTAINER_NAME)" ]; then
        echo "▶️ Starting container..."
        docker start $CONTAINER_NAME
    else
        echo "💻 Container already running."
    fi
else
    echo "❌ Container not found. Run setup.sh first."
    exit 1
fi

# Attach
echo "🔗 Attaching to '$CONTAINER_NAME'..."
docker exec -it $CONTAINER_NAME bash