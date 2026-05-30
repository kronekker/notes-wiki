# Kells system notes wiki

Welcome to the system notes wiki for my AMD Strix Halo workstation.

## Hardware Specifications

* **CPU/GPU:** AMD RYZEN AI MAX+ 395 w/ Radeon™ 8060S × 32
* **Memory:** 128GB LPPDDR5 shared memory
* **Storage:** 2 x 2.0 TB SSD drives
* **OS:** Fedora Linux 43 (Workstation Edition)

## System Utilities

* [Installation Overview](overview.md) - High-level summary of local services, commands, and routing paths.
* [Service Management](installs/service-management.md) - Interactive CLI tool to reload, restart, and monitor services.

## Documented Installations

Explore the installation and configuration details for the following services:

### Core Services
* [Terminal Homepage](installs/homepage.md) - Central landing page for all apps.
* [Nginx](installs/nginx.md) - Web server and modular app proxy.
* [Cloudflared](installs/cloudflared.md) - Secure remote access tunnel.

### AI & Agents
* [llama.cpp](installs/llama-cpp.md) - Local LLM server using Vulkan.
* [OpenWeb UI](installs/open-webui.md) - Web interface for AI models.
* [Local Model Manager](installs/model-management.md) - Cache scan & service control dashboard.
* [OpenRouter Vis](installs/openrouter-vis.md) - OpenRouter model statistics.
* [Hermes Agent](installs/hermes-agent.md) - Agent framework (Dashboard).
* [Hermes Web UI](installs/hermes-webui.md) - Web interface for Hermes Agent.

### Other Tools
* [Notes Wiki](installs/wiki.md) - This documentation system.
* [searxng](installs/searxng.md) - Locally hosted private search engine.
