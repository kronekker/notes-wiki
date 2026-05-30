# Cloudflared

Cloudflared service running on the workstation to provide secure remote access to local applications via Cloudflare Tunnels.

[Installation guide](https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/install-run/|Cloudflare Docs)

## Application Routes

| Hostname | Target | Description |
| :--- | :--- | :--- |
| `ssh.db-strix-halo.org` | `ssh://localhost:22` | SSH tunnel to workstation |
| `open-router.kronekker.ai` | `http://localhost:3001` | OpenRouter model visualization |
| `llama.kronekker.ai` | `http://localhost:8080` | llama.cpp chat UI |
| `open-web.kronekker.ai` | `http://localhost:3000` | OpenWeb UI |
| `www.kronekker.ai` | `http://localhost` | Nginx terminal homepage |
| `hermes.kronekker.ai` | `http://localhost:9119` | Hermes Agent Dashboard |
| `hermes-web.kronekker.ai` | `http://localhost:8787` | Hermes Web UI |
| `sear.kronekker.ai` | `http://localhost:8000` | SearXNG private search |
| `notes.kronekker.ai` | `http://localhost:8001` | Notes Wiki (MkDocs) |
| `scrape.kronekker.ai` | `http://localhost:3002` | Local Model Manager (Monorepo API & Web UI) |
| `ssh.kronekker.ai` | `ssh://localhost:22` | SSH tunnel to workstation |


## Security

All endpoints are locked down to admin only access (authenticated via Cloudflare Access).

## systemd service

The service is managed as a system-wide systemd service.

``` ini
# /etc/systemd/system/kron-cloudflared.service
[Unit]
Description=kron-cloudflared
After=network-online.target
Wants=network-online.target

[Service]
TimeoutStartSec=15
Type=notify
ExecStart=/usr/bin/cloudflared --no-autoupdate tunnel run --token <REDACTED_TOKEN>
Restart=on-failure
RestartSec=5s

[Install]
WantedBy=multi-user.target
```
