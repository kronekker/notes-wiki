# Local Model Manager

A unified, high-performance monorepo application designed to organize and configure local LLM engines running in `llama.cpp`.

[Public interface](https://scrape.kronekker.ai)

[Local interface](http://localhost:3002/)

## Features

- **Local Cache Inspection:** Scans `~/.cache/huggingface/hub` to view locally cached models using a native Python helper.
- **HuggingFace Search:** Search for GGUF models and view parameters, context lengths, and trending scores.
- **Service Automation:** Apply configuration changes directly from the UI, which updates the startup script and restarts the `kron-llama-server.service`.
- **System Metrics & Logging:** Displays server CPU/memory usage, request logs, and systemd logs in real time.

## systemd service

The Local Model Manager API and static UI are managed as a systemd user service.

``` ini
# /home/danielbellard/.config/systemd/user/kron-model-management.service
[Unit]
Description=Local Model Management API
After=network.target

[Service]
Type=simple
User=danielbellard
WorkingDirectory=/home/danielbellard/kronekker/model-manager/backend

# Define the port here
Environment=PORT=3002

ExecStart=/home/danielbellard/.bun/bin/bun run src/server.ts
Restart=on-failure

[Install]
WantedBy=default.target
```

## Architecture

The project is structured as an npm workspaces monorepo:
1. **Shared Package (`shared`)**: Common TypeScript interfaces ensuring strict API contracts between frontend and backend.
2. **Backend Server (`backend`)**: Express API server running on Bun/Node that coordinates system commands, reads/writes the runner script, and serves the static Angular client. It delegates cache scanning and HuggingFace Hub searches to `hf_helper.py`.
3. **Frontend Client (`frontend`)**: Standalone Angular SPA utilizing Signals for state management and AG Grid tables, designed with a premium dark glassmorphic dashboard theme.

## Setup & Running

Typically built and run using bun:

``` bash
# Navigate to the project directory
cd /home/danielbellard/kronekker/model-manager

# Install dependencies
bun install

# Build workspace packages
bun run build:bun

# Start in development mode (port 4200/3000)
bun run dev:bun
```
