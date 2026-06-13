#!/bin/bash

# Configuration
CONTAINER_NAME="hermes-agent"
PORT=7125
DATA_DIR="./data"

echo "🚀 Starting Hermes Agent Setup..."

# 1. Ensure environment is set up
echo "🛠️ Checking environment setup..."
if [ ! -d "$DATA_DIR" ]; then
    echo "Creating data directory at $DATA_DIR..."
    mkdir -p "$DATA_DIR"
fi

# 4. Start the agent
echo "⚡ Starting Hermes Agent with Docker Compose..."
docker-compose up -d --build

# 5. Verify status
echo "⏳ Waiting for agent to initialize..."
sleep 2
if [ "$(docker inspect -f '{{.State.Running}}' $CONTAINER_NAME 2>/dev/null)" == "true" ]; then
    echo "✅ Hermes Agent is up and running!"
    echo "Logs: docker-compose logs -f"
else
    echo "❌ Failed to start Hermes Agent. Check logs with 'docker-compose logs'"
    exit 1
fi
