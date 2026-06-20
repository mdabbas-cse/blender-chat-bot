#!/bin/bash
# Verify the Docker setup is working correctly

CONTAINER="ai-chatbot"
URL="http://localhost:7860"
PASS=0
FAIL=0

ok()   { echo "  [PASS] $1"; ((PASS++)); }
fail() { echo "  [FAIL] $1"; ((FAIL++)); }
info() { echo "  [INFO] $1"; }

echo ""
echo "AI Chatbot — Setup Verification"
echo "================================="
echo ""

# 1. Docker available
echo "1. Docker"
if docker info > /dev/null 2>&1; then
    ok "Docker is running"
    DOCKER_VER=$(docker --version | awk '{print $3}' | tr -d ',')
    info "Docker version: $DOCKER_VER"
else
    fail "Docker is not running"
fi

echo ""

# 2. Docker Compose available
echo "2. Docker Compose"
if docker compose version > /dev/null 2>&1; then
    ok "Docker Compose is available"
    COMPOSE_VER=$(docker compose version --short 2>/dev/null || echo "unknown")
    info "Compose version: $COMPOSE_VER"
else
    fail "Docker Compose not found"
fi

echo ""

# 3. Container running
echo "3. Container"
if docker ps --format '{{.Names}}' | grep -q "^$CONTAINER$"; then
    ok "Container '$CONTAINER' is running"
    UPTIME=$(docker inspect --format='{{.State.StartedAt}}' "$CONTAINER" 2>/dev/null)
    info "Started at: $UPTIME"
else
    fail "Container '$CONTAINER' is not running"
    info "Run: docker compose up -d"
fi

echo ""

# 4. Port accessible
echo "4. Web Interface"
if curl -sf -o /dev/null --max-time 5 "$URL"; then
    ok "Web UI is accessible at $URL"
else
    fail "Web UI at $URL is not responding"
    info "Check logs: docker logs $CONTAINER --tail 30"
fi

echo ""

# 5. Cache volume
echo "5. Model Cache Volume"
if docker volume ls --format '{{.Name}}' | grep -q "huggingface-cache"; then
    ok "Volume 'huggingface-cache' exists"
else
    info "Volume 'huggingface-cache' not yet created (created on first start)"
fi

echo ""

# 6. Required files
echo "6. Project Files"
for f in app.py Dockerfile docker-compose.yml requirements.txt; do
    if [ -f "$f" ]; then
        ok "$f exists"
    else
        fail "$f is missing"
    fi
done

echo ""
echo "================================="
echo "Results: $PASS passed, $FAIL failed"
echo ""

if [ "$FAIL" -eq 0 ]; then
    echo "Everything looks good! Chatbot is ready at $URL"
else
    echo "Some checks failed. See messages above for details."
fi
echo ""
