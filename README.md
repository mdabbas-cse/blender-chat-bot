# AI Chatbot - Facebook BlenderBot

A simple AI chatbot powered by Facebook's BlenderBot 400M model, served via a Gradio web interface and containerized with Docker.

## Features

- Conversational AI using `facebook/blenderbot-400M-distill`
- Web UI via Gradio at `http://localhost:7860`
- Conversation history (last 10 exchanges)
- Docker-based deployment

## Requirements

- Docker
- Docker Compose

## Quick Start

```bash
docker compose up --build
```

Then open [http://localhost:7860](http://localhost:7860) in your browser.

## Project Structure

```
.
├── app.py              # Main application (Gradio + BlenderBot)
├── Dockerfile          # Container build instructions
├── docker-compose.yml  # Service configuration
├── requirements.txt    # Python dependencies
├── Makefile            # Convenience commands
├── START.sh            # Quick start script
├── docker-helper.sh    # Docker management helper
├── quick-ref.sh        # Quick reference commands
└── verify-setup.sh     # Setup verification script
```

## Commands

| Command | Description |
|---|---|
| `make up` | Build and start the container |
| `make down` | Stop and remove the container |
| `make logs` | Follow container logs |
| `make restart` | Restart the container |
| `make shell` | Open a shell inside the container |
| `make status` | Show container status |

Or use the helper script:

```bash
./docker-helper.sh start
./docker-helper.sh stop
./docker-helper.sh logs
./docker-helper.sh status
```

## Configuration

| Variable | Default | Description |
|---|---|---|
| `HF_HOME` | `/app/cache` | HuggingFace model cache directory |
| `TRANSFORMERS_CACHE` | `/app/cache` | Transformers cache directory |

## First Run

The first startup downloads the BlenderBot model (~800 MB). Subsequent starts use the cached model and are much faster.

## Troubleshooting

See [NETWORK-TROUBLESHOOTING.md](NETWORK-TROUBLESHOOTING.md) for common network issues.
See [DOCKER.md](DOCKER.md) for Docker-specific guidance.
