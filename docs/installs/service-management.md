# Service Management

To simplify administrative tasks and consolidate active services on the workstation, an interactive service manager script is provided at [/home/danielbellard/scripts/manage_services.sh](file:///home/danielbellard/scripts/manage_services.sh).

This script allows you to quickly restart services, reload systemd configuration profiles, and tail real-time journal logs through an interactive command-line selector.

---

## Service Scope

The script is simplified to target **only** the services actively managed under the `kron-` prefix:

### User Services
* `kron-hermes-dashboard.service` - Hermes Agent Framework Dashboard
* `kron-hermes-gateway.service` - Hermes Agent Gateway
* `kron-llama-server.service` - Local Llama.cpp Server Container
* `kron-model-management.service` - Local Model Management API
* `kron-notes-wiki.service` - This MkDocs Notes Wiki
* `kron-openrouter-vis.service` - OpenRouter Model Visualization

### System Services
* `kron-nginx.service` - System Nginx HTTP & Reverse Proxy

---

## How to Use

Simply execute the script from your terminal:

```bash
/home/danielbellard/scripts/manage_services.sh
```

### Script Execution Flow
1. **Scans Configuration**: Automatically queries systemd to list active service units matching `kron-` (user services) and `kron-nginx` (system service).
2. **TUI Dashboard Display**: Outputs a formatted text user interface (TUI) displaying the status and the last 3 lines of logs for every service in scope:
   ```text
   =================================================================
                     KELLS SYSTEM SERVICES STATUS                   
   =================================================================
   ● kron-nginx.service (system) - [active (running)]
      Recent logs:
         May 29 15:51:42 fedora systemd[1]: Starting kron-nginx.service...
         May 29 15:51:42 fedora nginx[143760]: nginx: config file is ok
         May 29 15:51:42 fedora systemd[1]: Started kron-nginx.service.
   -----------------------------------------------------------------
   ● kron-llama-server.service (user) - [active (running)]
      Recent logs:
         ...
   ```
3. **Interactive Selection**: Presents a numbered selection menu underneath the dashboard:
   ```text
   Select a service to manage:
   1) system:kron-nginx.service
   2) user:kron-hermes-dashboard.service
   3) user:kron-hermes-gateway.service
   ...
   Enter number (or 'q' to quit):
   ```
4. **Applies Changes**:
   * Reloads the corresponding systemd daemon (`systemctl daemon-reload` or `sudo systemctl daemon-reload` for system services).
   * Restarts the chosen service.
   * Instantly spawns a live log follower (`journalctl -f` / `journalctl --user -f`) starting with the last 50 entries to monitor startup behavior (Press `Ctrl+C` to exit the log follower).
