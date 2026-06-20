#!/bin/bash
# Quick start script for the AI Chatbot

set -e

echo "=============================="
echo " AI Chatbot - Starting Up"
echo "=============================="

# Check Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "ERROR: Docker is not running. Please start Docker and try again."
    exit 1
fi

# Check docker compose is available
if ! docker compose version > /dev/null 2>&1; then
    echo "ERROR: Docker Compose not found. Please install Docker Compose."
    exit 1
fi

echo "Building and starting the container..."
docker compose up --build -d

echo ""
echo "Waiting for the service to be ready..."
sleep 5

# Check the container is running
STATUS=$(docker compose ps --format json 2>/dev/null | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('State','unknown'))" 2>/dev/null || echo "unknown")

if docker compose ps | grep -q "Up"; then
    echo ""
    echo "=============================="
    echo " Chatbot is running!"
    echo " URL: http://localhost:7860"
    echo "=============================="
    echo ""
    echo "Note: First chat message may take 30-60 seconds"
    echo "      while the AI model loads."
    echo ""
    echo "To view logs:  docker logs ai-chatbot -f"
    echo "To stop:       docker compose down"
else
    echo ""
    echo "ERROR: Container failed to start. Check logs:"
    echo "  docker logs ai-chatbot"
    exit 1
fi
