#!/bin/bash
# Docker management helper for the AI Chatbot

CONTAINER="ai-chatbot"
SERVICE="chatbot"
URL="http://localhost:7860"

usage() {
    echo ""
    echo "Usage: $0 <command>"
    echo ""
    echo "Commands:"
    echo "  start     Build and start the container"
    echo "  stop      Stop and remove the container"
    echo "  restart   Restart the container"
    echo "  build     Rebuild the Docker image"
    echo "  logs      Follow container logs (Ctrl+C to exit)"
    echo "  shell     Open a bash shell inside the container"
    echo "  status    Show container status and health"
    echo "  clean     Remove container, image, and volumes"
    echo "  health    Check if the web app is responding"
    echo ""
}

check_docker() {
    if ! docker info > /dev/null 2>&1; then
        echo "ERROR: Docker is not running."
        exit 1
    fi
}

cmd_start() {
    check_docker
    echo "Starting AI Chatbot..."
    docker compose up --build -d
    echo "Running at $URL"
}

cmd_stop() {
    check_docker
    echo "Stopping AI Chatbot..."
    docker compose down
    echo "Stopped."
}

cmd_restart() {
    check_docker
    echo "Restarting AI Chatbot..."
    docker compose restart
    echo "Restarted. URL: $URL"
}

cmd_build() {
    check_docker
    echo "Rebuilding Docker image..."
    docker compose build
    echo "Build complete."
}

cmd_logs() {
    check_docker
    echo "Following logs for $CONTAINER (Ctrl+C to exit)..."
    docker logs "$CONTAINER" -f
}

cmd_shell() {
    check_docker
    echo "Opening shell in $CONTAINER..."
    docker exec -it "$CONTAINER" /bin/bash
}

cmd_status() {
    check_docker
    echo ""
    echo "=== Container Status ==="
    docker compose ps
    echo ""
    echo "=== Resource Usage ==="
    docker stats "$CONTAINER" --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}" 2>/dev/null || echo "Container not running."
    echo ""
}

cmd_clean() {
    check_docker
    echo "WARNING: This will remove the container, image, and all cached model data."
    read -r -p "Are you sure? (y/N) " confirm
    if [[ "$confirm" =~ ^[Yy]$ ]]; then
        docker compose down -v --rmi local
        echo "Cleaned up."
    else
        echo "Aborted."
    fi
}

cmd_health() {
    echo -n "Checking $URL ... "
    if curl -sf -o /dev/null "$URL"; then
        echo "OK (HTTP 200)"
    else
        echo "FAILED — container may still be starting or is unhealthy."
        echo "Check logs: docker logs $CONTAINER --tail 20"
    fi
}

case "$1" in
    start)   cmd_start ;;
    stop)    cmd_stop ;;
    restart) cmd_restart ;;
    build)   cmd_build ;;
    logs)    cmd_logs ;;
    shell)   cmd_shell ;;
    status)  cmd_status ;;
    clean)   cmd_clean ;;
    health)  cmd_health ;;
    *)       usage ;;
esac
