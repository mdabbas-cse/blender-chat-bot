# Docker Setup Summary

## What Was Set Up

- **Base image**: `python:3.10-slim`
- **Application**: Gradio web app serving Facebook BlenderBot 400M
- **Port**: `7860` (host) → `7860` (container)
- **User**: Non-root `appuser` (UID 1000)
- **Cache volume**: `huggingface-cache` mounted at `/app/cache`

## Services

| Service | Container Name | Port |
|---|---|---|
| chatbot | ai-chatbot | 7860 |

## Volumes

| Volume | Mount Point | Purpose |
|---|---|---|
| `huggingface-cache` | `/app/cache` | Model cache (persists across restarts) |
| `./logs` | `/app/logs` | Application logs |

## Environment Variables

| Variable | Value |
|---|---|
| `HF_HOME` | `/app/cache` |
| `TRANSFORMERS_CACHE` | `/app/cache` |
| `PYTHONUNBUFFERED` | `1` |

## Key Files

| File | Purpose |
|---|---|
| `Dockerfile` | Image build instructions |
| `docker-compose.yml` | Service definition |
| `requirements.txt` | Python package pins |
| `app.py` | Application entrypoint |

## Package Versions (Pinned)

| Package | Version |
|---|---|
| gradio | 4.44.1 |
| transformers | 4.40.2 |
| torch | 2.1.1+cpu |
| fastapi | 0.115.8 |
| starlette | 0.40.0 |
| numpy | 1.24.3 |
| jinja2 | 3.1.2 |
