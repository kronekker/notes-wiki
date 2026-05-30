# OpenWeb UI

A user-friendly WebUI for LLMs, supporting various backends including llama.cpp.

[Installation guide](https://docs.openwebui.com/|Official Docs)

[Public interface](https://open-web.kronekker.ai)

[Local interface](http://localhost:3000/)

## systemd service

OpenWeb UI is managed as a system-wide systemd service running under the user `danielbellard`.

``` ini
# /etc/systemd/system/kron-open-webui.service
[Unit]
Description=Open WebUI Systemd Service
After=network-online.target
Wants=network-online.target

[Service]
User=danielbellard
Group=danielbellard
WorkingDirectory=/opt/openwebui
ExecStart=/opt/openwebui/venv/bin/open-webui serve --port 3000
Restart=always
RestartSec=5
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=multi-user.target
```

## install process

Typically installed via pip in a virtual environment.

``` bash
# Example installation (refer to official docs for details)
python -m venv /opt/openwebui/venv
/opt/openwebui/venv/bin/pip install open-webui
```
