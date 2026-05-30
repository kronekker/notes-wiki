# Installation Overview

This page provides a targeted, high-level summation of all services configured and installed on the workstation. Use this page for quick reference on local endpoints, remote routing, and execution commands.

---

## Summary Table

| Service Name | Description | Local Target / Port | External Hostname | Process/Service Management |
| :--- | :--- | :--- | :--- | :--- |
| **[Terminal Homepage](homepage.md)** | Dark-themed central dashboard/landing page | `http://localhost:80` | `www.kronekker.ai` | `kron-nginx.service` (System) |
| **[Nginx](nginx.md)** | Modular reverse proxy and static site host | `http://localhost:80` | `www.kronekker.ai` | `kron-nginx.service` (System) |
| **[Cloudflared](cloudflared.md)** | Secure remote access tunnel daemon | N/A | Multiple | `kron-cloudflared.service` (System) |
| **[llama.cpp](llama-cpp.md)** | Local LLM server running in a Vulkan Toolbx container | `http://localhost:8080` | `llama.kronekker.ai` | `kron-llama-server.service` (User) |
| **[OpenWeb UI](open-webui.md)** | Responsive chat interface for local/external models | `http://localhost:3000` | `open-web.kronekker.ai` | `kron-open-webui.service` (System) |
| **[Local Model Manager](model-management.md)** | HuggingFace search, local cache viewer, and runner config | `http://localhost:3002` | `scrape.kronekker.ai` | `kron-model-management.service` (User) |
| **[OpenRouter Vis](openrouter-vis.md)** | Statistics visualization tool for OpenRouter models | `http://localhost:3001` | `open-router.kronekker.ai` | `kron-openrouter-vis.service` (User) |
| **[Hermes Agent](hermes-agent.md)** | Nous Research Agent Framework TUI Dashboard & Gateway | `http://localhost:9119` (Dashboard) | `hermes.kronekker.ai` (Dashboard) | `kron-hermes-dashboard.service` (User) & `kron-hermes-gateway.service` (User) |
| **[Hermes Web UI](hermes-webui.md)** | Lightweight web-based frontend for Hermes Agent | `http://localhost:8787` | `hermes-web.kronekker.ai` | `kron-hermes-web.service` (System) |
| **[SearXNG](searxng.md)** | Privacy-respecting aggregated search engine | `http://localhost:8000` | `sear.kronekker.ai` | Docker Compose (Run in `/home/danielbellard/searxng`) |
| **[Notes Wiki](wiki.md)** | This MkDocs notes wiki service | `http://localhost:8001` | `notes.kronekker.ai` | `kron-notes-wiki.service` (User) |
| **System SSH Access** | Remote terminal command execution | `ssh://localhost:22` | `ssh.kronekker.ai` & `ssh.db-strix-halo.org` | `sshd.service` (System) |

---

## Detailed Summation

### 1. Terminal Homepage
* **Description:** The central glassmorphic dark-theme portal for accessing local services and status metrics.
* **Core Command / Daemon:** Served statically by Nginx:
  ```bash
  /usr/sbin/nginx
  ```
  Service file: [/etc/systemd/system/kron-nginx.service](file:///etc/systemd/system/kron-nginx.service)
* **Cloudflare Mapping:**
  * **Hostname:** `www.kronekker.ai`
  * **Local Target:** `http://localhost:80` (Standard HTTP)

### 2. Nginx
* **Description:** Reverse proxy and HTTP server. Handles the workstation dashboard and serves modular static web applications (e.g. LLM training lessons at `/llm_training/`).
* **Core Command / Daemon:**
  ```bash
  /usr/sbin/nginx
  ```
  Service file: [/etc/systemd/system/kron-nginx.service](file:///etc/systemd/system/kron-nginx.service)
* **Cloudflare Mapping:**
  * **Hostname:** `www.kronekker.ai`
  * **Local Target:** `http://localhost:80` (Modular locations matched inside `/etc/nginx/default.d/*.conf`)

### 3. Cloudflared
* **Description:** Establishes secure outbound connections to Cloudflare, enabling zero-trust authenticated remote access via Cloudflare Access rules.
* **Core Command / Daemon:**
  ```bash
  /usr/bin/cloudflared --no-autoupdate tunnel run --token <REDACTED_TOKEN>
  ```
  Service file: [/etc/systemd/system/kron-cloudflared.service](file:///etc/systemd/system/kron-cloudflared.service)
* **Cloudflare Mapping:** Acts as the entrypoint daemon managing all inbound tunnels shown in the table. Also routes `ssh.kronekker.ai` and `ssh.db-strix-halo.org` to `ssh://localhost:22`.

### 4. llama.cpp
* **Description:** Local LLM execution server. Optimized for AMD Strix Halo APUs (leveraging Radeon 8060S Vulkan acceleration) by running inside a Toolbx container.
* **Core Command / Daemon:** Executes a wrapper script that runs:
  ```bash
  exec /usr/bin/toolbox run --container llama-vulkan-radv llama-server \
    --no-mmap --flash-attn 1 --parallel 4 --gpu-layers 999 --jinja \
    --host 0.0.0.0 --port 8080 --ctx-size 262144 -hf unsloth/Qwen3.6-35B-A3B-GGUF:UD-Q8_K_XL
  ```
  Wrapper script: [/home/danielbellard/.local/bin/start-llama-cpp.sh](file:///home/danielbellard/.local/bin/start-llama-cpp.sh)
  Service file: [~/.config/systemd/user/kron-llama-server.service](file:///home/danielbellard/.config/systemd/user/kron-llama-server.service)
* **Cloudflare Mapping:**
  * **Hostname:** `llama.kronekker.ai`
  * **Local Target:** `http://localhost:8080`

### 5. OpenWeb UI
* **Description:** Interactive, web-based user interface for local models, allowing user accounts, chat history, document uploads, and API routing.
* **Core Command / Daemon:**
  ```bash
  /opt/openwebui/venv/bin/open-webui serve --port 3000
  ```
  Service file: [/etc/systemd/system/kron-open-webui.service](file:///etc/systemd/system/kron-open-webui.service)
* **Cloudflare Mapping:**
  * **Hostname:** `open-web.kronekker.ai`
  * **Local Target:** `http://localhost:3000`

### 6. Local Model Manager
* **Description:** High-performance Angular/Bun monorepo app that scans HuggingFace caches, searches models, and automatically overwrites parameters and restarts `kron-llama-server.service`.
* **Core Command / Daemon:**
  ```bash
  /home/danielbellard/.bun/bin/bun run src/server.ts
  ```
  Service file: [~/.config/systemd/user/kron-model-management.service](file:///home/danielbellard/.config/systemd/user/kron-model-management.service)
* **Cloudflare Mapping:**
  * **Hostname:** `scrape.kronekker.ai`
  * **Local Target:** `http://localhost:3002`

### 7. OpenRouter Vis
* **Description:** Custom statistics dashboard visualizing OpenRouter LLM service metrics and costs.
* **Core Command / Daemon:**
  ```bash
  /home/danielbellard/.bun/bin/bun run src/server.ts
  ```
  Service file: [~/.config/systemd/user/kron-openrouter-vis.service](file:///home/danielbellard/.config/systemd/user/kron-openrouter-vis.service)
* **Cloudflare Mapping:**
  * **Hostname:** `open-router.kronekker.ai`
  * **Local Target:** `http://localhost:3001`

### 8. Hermes Agent
* **Description:**nousresearch local AI agent framework. Composed of a terminal/web dashboard (TUI) and a messaging gateway system.
* **Core Command / Daemon:**
  * **Dashboard:** `/home/danielbellard/.local/bin/hermes dashboard --insecure --tui`
    * Service file: [~/.config/systemd/user/kron-hermes-dashboard.service](file:///home/danielbellard/.config/systemd/user/kron-hermes-dashboard.service)
  * **Gateway:** `/home/danielbellard/.hermes/hermes-agent/venv/bin/python -m hermes_cli.main gateway run --replace`
    * Service file: [~/.config/systemd/user/kron-hermes-gateway.service](file:///home/danielbellard/.config/systemd/user/kron-hermes-gateway.service)
* **Cloudflare Mapping:**
  * **Hostname:** `hermes.kronekker.ai`
  * **Local Target:** `http://localhost:9119` (Exposes the dashboard UI)

### 9. Hermes Web UI
* **Description:** Dark-themed web application matching the features and execution options of the Hermes Agent CLI.
* **Core Command / Daemon:** Runs via start script:
  ```bash
  /bin/bash /home/danielbellard/hermes-webui/start.sh
  ```
  Service file: [/etc/systemd/system/kron-hermes-web.service](file:///etc/systemd/system/kron-hermes-web.service)
* **Cloudflare Mapping:**
  * **Hostname:** `hermes-web.kronekker.ai`
  * **Local Target:** `http://localhost:8787`

### 10. SearXNG
* **Description:** A private, multi-backend metasearch engine aggregator running locally.
* **Core Command / Daemon:** Run via Docker Compose:
  ```bash
  docker compose up -d
  ```
  Working directory: [/home/danielbellard/searxng](file:///home/danielbellard/searxng)
* **Cloudflare Mapping:**
  * **Hostname:** `sear.kronekker.ai`
  * **Local Target:** `http://localhost:8000`

### 11. Notes Wiki (MkDocs)
* **Description:** The documentation platform you are currently reading, built dynamically from Markdown sources on change.
* **Core Command / Daemon:**
  ```bash
  /home/danielbellard/.local/bin/mkdocs serve -a localhost:8001 -t readthedocs
  ```
  Service file: [~/.config/systemd/user/kron-notes-wiki.service](file:///home/danielbellard/.config/systemd/user/kron-notes-wiki.service)
* **Cloudflare Mapping:**
  * **Hostname:** `notes.kronekker.ai`
  * **Local Target:** `http://localhost:8001`
