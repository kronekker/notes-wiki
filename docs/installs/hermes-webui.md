# Hermes Web UI

A lightweight, dark-themed web app interface for [Hermes Agent](https://hermes-agent.nousresearch.com/). It provides full parity with the CLI experience.

[Application website](https://hermes-agent.nousresearch.com/)

[Public interface](https://hermes-web.kronekker.ai)

[Local interface](http://localhost:8787/)

## systemd service

The Hermes Web UI is managed as a system-wide systemd service.

``` ini
# /etc/systemd/system/kron-hermes-web.service
[Service]
User=danielbellard
Group=danielbellard
WorkingDirectory=/home/danielbellard/hermes-webui/
ExecStart=/bin/bash /home/danielbellard/hermes-webui/start.sh
Type=forking
Restart=always
```

## install process

``` bash
git clone https://github.com/nesquena/hermes-webui.git hermes-webui
cd hermes-webui
python3 bootstrap.py
```

The bootstrap will detect the Hermes Agent and set up a Python environment with the required dependencies.
