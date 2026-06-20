#!/bin/bash
# Quick reference — prints common Docker commands for this project

cat << 'EOF'

AI Chatbot — Quick Reference
==============================

START / STOP
  docker compose up -d              Start container (detached)
  docker compose up --build -d      Rebuild image and start
  docker compose down               Stop and remove container
  docker compose restart            Restart container

LOGS & STATUS
  docker logs ai-chatbot -f         Follow logs (Ctrl+C to exit)
  docker logs ai-chatbot --tail 50  Last 50 log lines
  docker compose ps                 Container status
  docker stats ai-chatbot           Live CPU/memory usage

DEBUGGING
  docker exec -it ai-chatbot /bin/bash      Shell inside container
  docker exec ai-chatbot pip list           List installed packages
  docker exec ai-chatbot ls /app/cache      Check model cache

CLEANUP
  docker compose down -v            Stop + remove volumes (clears model cache)
  docker compose down --rmi local   Stop + remove image

WEB UI
  http://localhost:7860             Chatbot interface

HELPER SCRIPTS
  ./START.sh                        Start with status check
  ./docker-helper.sh <command>      Full management helper
  make help                         Show Makefile targets

EOF
