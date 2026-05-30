# OpenRouter Model Visualization

A tool for visualizing OpenRouter models, built with a Kronekker TypeScript Boilerplate (Angular + Node.js/Bun).

[Public interface](https://open-router.kronekker.ai)

[Local interface](http://localhost:3001/)

## systemd service

OpenRouter Model Visualization is managed as a systemd user service.

``` ini
# /home/danielbellard/.config/systemd/user/kron-openrouter-vis.service
[Unit]
Description=OpenRouter model visualization
After=network.target

[Service]
Type=simple
User=danielbellard
WorkingDirectory=/home/danielbellard/kronekker/openrouter_model_visualization/backend

# Define the port here
Environment=PORT=3001

ExecStart=/home/danielbellard/.bun/bin/bun run src/server.ts
Restart=on-failure

[Install]
WantedBy=default.target
```

## install process

Typically installed via bun in the project directory.

``` bash
# Navigate to the project directory
cd /home/danielbellard/kronekker/openrouter_model_visualization

# Install dependencies
bun install

# Build and start (or use the systemd service)
# The service uses: /home/danielbellard/.bun/bin/bun run src/server.ts
```
