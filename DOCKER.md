# Docker Guide

## Building the Image

```bash
docker compose build
```

## Starting the Service

```bash
docker compose up -d
```

## Stopping the Service

```bash
docker compose down
```

## Viewing Logs

```bash
docker logs ai-chatbot -f
```

## Rebuilding After Code Changes

```bash
docker compose up --build -d
```

## Shell Access

```bash
docker exec -it ai-chatbot /bin/bash
```

## Resource Limits

Configured in `docker-compose.yml`:

```yaml
deploy:
  resources:
    limits:
      cpus: '2'
      memory: 4G
    reservations:
      cpus: '1'
      memory: 2G
```

Adjust these based on your machine's available resources.

## Model Cache

The HuggingFace model is cached in a named Docker volume (`huggingface-cache`) mounted at `/app/cache`. This persists the model across container restarts so it only downloads once.

To clear the cache and force a re-download:

```bash
docker volume rm hugging-face_huggingface-cache
```

## Health Check

The container has a built-in health check that polls `http://localhost:7860` every 30 seconds. Check the status with:

```bash
docker compose ps
```

## Logs

Container logs are written to `./logs/` and also available via:

```bash
docker logs ai-chatbot
```

Log rotation is configured at 10 MB per file, max 3 files.
