.PHONY: help up down restart logs shell status build clean

help:
	@echo ""
	@echo "AI Chatbot - Docker Commands"
	@echo "============================="
	@echo "  make up        Build and start the container"
	@echo "  make down      Stop and remove the container"
	@echo "  make restart   Restart the container"
	@echo "  make build     Rebuild the Docker image"
	@echo "  make logs      Follow container logs"
	@echo "  make shell     Open shell inside container"
	@echo "  make status    Show container status"
	@echo "  make clean     Remove container, image, and volumes"
	@echo ""

up:
	docker compose up --build -d
	@echo "Chatbot running at http://localhost:7860"

down:
	docker compose down

restart:
	docker compose restart

build:
	docker compose build

logs:
	docker logs ai-chatbot -f

shell:
	docker exec -it ai-chatbot /bin/bash

status:
	docker compose ps

clean:
	docker compose down -v --rmi local
	@echo "Container, image, and volumes removed."
