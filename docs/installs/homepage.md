# Terminal Homepage

The central landing page for the workstation, providing quick access to all local and cloud-mapped services.

[Public interface](https://www.kronekker.ai)

[Local interface](http://localhost/)

## Features

- Built with Tailwind CSS and Font Awesome.
- Displays status and provides links to both local (localhost) and remote (Cloudflare) endpoints.
- Dark-themed, glassmorphism design.

## systemd service

The landing page is served by Nginx, which is managed as a system service.

``` ini
# /etc/systemd/system/kron-nginx.service
[Unit]
Description=The nginx HTTP and reverse proxy server
After=network-online.target remote-fs.target nss-lookup.target
Wants=network-online.target

[Service]
Type=forking
PIDFile=/run/nginx.pid
ExecStartPre=/usr/bin/rm -f /run/nginx.pid
ExecStartPre=/usr/sbin/nginx -t
ExecStart=/usr/sbin/nginx
ExecReload=/usr/sbin/nginx -s reload
KillSignal=SIGQUIT
TimeoutStopSec=5
KillMode=mixed
PrivateTmp=true

[Install]
WantedBy=multi-user.target
```

## Hosted Static Apps

The following static applications are also served by this Nginx instance:

- **LLM Fundamentals:** Visual journey through LLM mechanics (`/llm_training/`).
