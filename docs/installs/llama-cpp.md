# llama.cpp

Local LLM server running on AMD Strix Halo hardware utilizing Vulkan for acceleration.

[Public interface](https://llama.kronekker.ai)

[Local interface](http://localhost:8080/)

## Installation & Updates

Instead of installing `llama.cpp` directly on the host, the system uses pre-built Toolbx containers configured specifically for AMD Strix Halo hardware. The container configuration and update scripts are located in the [amd-strix-halo-toolboxes](file:///home/danielbellard/amd-strix-halo-toolboxes/) repository.

### Updating the Toolboxes
To pull the latest nightly/stable image and recreate the Toolbx container(s), run the [refresh-toolboxes.sh](file:///home/danielbellard/amd-strix-halo-toolboxes/refresh-toolboxes.sh) script:

```bash
# Refresh all configured toolboxes (including llama-vulkan-radv)
/home/danielbellard/amd-strix-halo-toolboxes/refresh-toolboxes.sh all

# Or refresh only the Vulkan RADV toolbox:
/home/danielbellard/amd-strix-halo-toolboxes/refresh-toolboxes.sh llama-vulkan-radv
```

This script:
1. Detects whether `toolbox` or `distrobox` is installed.
2. Removes the existing container (`toolbox rm -f <name>`).
3. Pulls the latest image from Docker Hub (typically `docker.io/kyuz0/amd-strix-halo-toolboxes:vulkan-radv` for Vulkan RADV).
4. Recreates the container with the correct GPU device access and permissions:
   ```bash
   toolbox create llama-vulkan-radv \
     --image docker.io/kyuz0/amd-strix-halo-toolboxes:vulkan-radv \
     -- --device /dev/dri --group-add video --security-opt seccomp=unconfined
   ```
5. Automatically cleans up dangling or old container images.

---

## Service Management

The `llama-server` is run as a systemd user service that executes the runner script.

### Systemd Service Configuration
Located at `~/.config/systemd/user/kron-llama-server.service`:

```ini
[Unit]
Description=Llama Server Container
After=network.target

[Service]
Type=simple
ExecStart=/home/danielbellard/.local/bin/start-llama-cpp.sh
Restart=on-failure
RestartSec=10

[Install]
WantedBy=default.target
```

### Controlling the Service
Use standard `systemctl` commands with the `--user` flag:

```bash
# Start the service
systemctl --user start kron-llama-server

# Stop the service
systemctl --user stop kron-llama-server

# Restart the service (applies configuration changes)
systemctl --user restart kron-llama-server

# Check service status and logs
systemctl --user status kron-llama-server
```

---

## Service Runner Script

The systemd service executes the wrapper script [/home/danielbellard/.local/bin/start-llama-cpp.sh](file:///home/danielbellard/.local/bin/start-llama-cpp.sh), which launches `llama-server` inside the toolbox.

```bash
#!/bin/bash

# --- PYTHON INJECTION TARGETS ---
# Your Python script should look for these three specific variables
MODEL_NAME="unsloth/Qwen3.6-35B-A3B-GGUF"
MODEL_QUANT="UD-Q8_K_XL"
MODEL_CTX="262144"
# --------------------------------

LLM_COREPARAMS=(
  --no-mmap
  --flash-attn 1
  --parallel 4
  --gpu-layers 999
  --jinja
)

LLM_HOSTPARAMS=(
  --host 0.0.0.0
  --port 8080
)

# Use interpolation to build the parameters
# Note: No space between the variable and the colon
LLM_MODELPARAMS=(
  --ctx-size "$MODEL_CTX"
  -hf "${MODEL_NAME}:${MODEL_QUANT}"
)

exec /usr/bin/toolbox run --container llama-vulkan-radv llama-server \
  "${LLM_COREPARAMS[@]}" \
  "${LLM_HOSTPARAMS[@]}" \
  "${LLM_MODELPARAMS[@]}" 2>&1
```

> [!IMPORTANT]
> - **Unified Memory Parameters**: The runner script utilizes `--no-mmap` and `--flash-attn 1`. These are critical on AMD Strix Halo to prevent performance issues and system crashes.
> - **Direct Execution**: The wrapper uses `exec toolbox run --container llama-vulkan-radv llama-server ...` to replace the shell process with the container execution, allowing systemd to manage the container lifecycle directly.

