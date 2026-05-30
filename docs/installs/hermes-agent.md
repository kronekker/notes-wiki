# Hermes Agent

Hermes Agent framework running locally, configured to use the workstation's llama.cpp model.

[Application website](https://hermes-agent.nousresearch.com/)

[Public interface](https://hermes.kronekker.ai)

[Local interface](http://localhost:9119/)

## systemd services

The Hermes framework components are managed as systemd user services.

### Hermes Dashboard

``` ini
# /home/danielbellard/.config/systemd/user/kron-hermes-dashboard.service
[Unit]
Description=Hermes Agent Framework Dashboard
After=network-online.target

[Service]
Environment="PATH=/home/danielbellard/.local/bin:/usr/local/bin:/usr/bin"
WorkingDirectory=/home/danielbellard
ExecStart=/home/danielbellard/.local/bin/hermes dashboard --insecure --tui
Restart=always
RestartSec=5
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=default.target
```

### Hermes Gateway

``` ini
# /home/danielbellard/.config/systemd/user/kron-hermes-gateway.service
[Unit]
Description=Hermes Agent Gateway - Messaging Platform Integration
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
ExecStart=/home/danielbellard/.hermes/hermes-agent/venv/bin/python -m hermes_cli.main gateway run --replace
WorkingDirectory=/home/danielbellard/.hermes/hermes-agent
Environment="PATH=/home/danielbellard/.hermes/hermes-agent/venv/bin:..."
Environment="VIRTUAL_ENV=/home/danielbellard/.hermes/hermes-agent/venv"
Environment="HERMES_HOME=/home/danielbellard/.hermes"
Restart=always
RestartSec=60
KillMode=mixed
KillSignal=SIGTERM

[Install]
WantedBy=default.target
```

## install process

Refer to the [official website](https://hermes-agent.nousresearch.com/) for installation instructions.
