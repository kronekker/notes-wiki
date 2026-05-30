# Project: Kells system notes wiki

This is a personal documentation project built with **MkDocs**. It serves as a wiki for documenting the hardware specifications, installation procedures, and system configurations for a specific high-performance workstation running Fedora Linux.

## Directory Overview
The project is structured as a standard MkDocs repository:
- `mkdocs.yml`: The primary configuration file for the site, defining theme, navigation, and site metadata.
- `docs/`: Contains the Markdown source files for the wiki.
    - `index.md`: The homepage, providing hardware specs and an overview of documented services.
    - `installs/`: A subdirectory containing detailed installation guides for various services (e.g., Nginx, llama.cpp, Cloudflared).
- `refresh-wiki.sh`: A management script to reload and restart the `kron-notes-wiki.service` user unit.
- `restart-wiki.sh`: An enhanced management script that reloads the daemon, restarts the service, and displays its status.

## Key Files
- **`mkdocs.yml`**: Configures the `readthedocs` theme and the navigation structure.
- **`refresh-wiki.sh` / `restart-wiki.sh`**: Bash scripts for applying changes to the running systemd service.
- **`docs/index.md`**: Provides high-level system info (AMD Strix Halo, 128GB RAM, Fedora 43).
- **`docs/installs/llama-cpp.md`**: Example of a detailed installation guide, including systemd service configurations and containerization (toolbox) details.

## Usage
The wiki is intended to be used as a reference for maintaining and reproducing the workstation's setup.

### Service Management
- **`./restart-wiki.sh`**: Recommended script to reload the systemd user daemon, restart the `kron-notes-wiki.service`, and verify its status.
- **`./refresh-wiki.sh`**: Legacy script to reload and restart the service.

### Building and Serving
To work with this wiki locally, use the standard MkDocs commands:
- **`mkdocs serve`**: Starts a local development server at `http://127.0.0.1:8000/`.
- **`mkdocs build`**: Generates the static site in the `site/` directory (not currently present in root).

## Conventions
- **Markdown**: All documentation is written in GitHub-flavored Markdown.
- **Systemd**: Service configurations are often documented within the relevant installation guides.
- **Toolbox**: Many AI-related services are documented as running within Fedora Toolbox containers for isolation.
