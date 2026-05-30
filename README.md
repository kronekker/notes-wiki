# Kells System Notes Wiki

This repository contains the source code and configuration for **Kells System Notes Wiki**—a personal documentation wiki built with [MkDocs](https://www.mkdocs.org/). It serves as a central reference for documenting the hardware specifications, installation processes, system services, and local configurations for a high-performance **AMD Strix Halo Workstation** running Fedora Linux.

---

## 🖥️ Workstation Specifications

The documentation details configurations optimized for the following workstation hardware and OS:
- **CPU/GPU:** AMD RYZEN AI MAX+ 395 with Radeon™ 8060S Graphics
- **Memory:** 128GB LPDDR5 shared memory (ideal for hosting large language models)
- **Storage:** Dual 2.0 TB SSD drives
- **Operating System:** Fedora Linux 43 (Workstation Edition)

---

## 📂 Project Structure

```text
├── docs/                      # Markdown source files for the wiki
│   ├── css/
│   │   └── custom.css         # Custom premium dark mode CSS overrides
│   ├── installs/              # Installation guides (Nginx, llama.cpp, Cloudflared, etc.)
│   ├── index.md               # Homepage (Hardware specs and overview)
│   └── overview.md            # Service routing overview and navigation mappings
├── mkdocs.yml                 # Primary configuration file (theme, navigation, extra_css)
├── refresh-wiki.sh            # Legacy script to reload & restart user systemd service
├── restart-wiki.sh            # Enhanced user systemd service management script
└── README.md                  # This repository overview
```

---

## ⚡ MkDocs Server & Systemd Service

The wiki runs as a local web service and can be served either during development or as a persistent systemd user unit.

### Local Development
To preview the site locally and take advantage of live-reloading:
```bash
mkdocs serve
```
By default, this serves the site on `http://127.0.0.1:8000/`.

To build the static site files into the `site/` folder:
```bash
mkdocs build
```

### Persistent systemd User Service
The wiki runs continuously in the background on the workstation as a systemd user service listening on port `8001` (`http://localhost:8001/`).

- **Service File:** `~/.config/systemd/user/kron-notes-wiki.service`
- **Helper Scripts:**
  - `./restart-wiki.sh`: Reloads the systemd user daemon, restarts the `kron-notes-wiki.service` unit, and displays its current execution log and status. (Recommended)
  - `./refresh-wiki.sh`: Legacy script to reload systemd and restart the service.

To manage the user service manually:
```bash
# Reload user daemon configuration
systemctl --user daemon-reload

# Start/Stop/Restart the service
systemctl --user restart kron-notes-wiki.service

# Check service logs and status
systemctl --user status kron-notes-wiki.service
```

---

## 🎨 CSS Customizations

The wiki utilizes the classic `readthedocs` theme but applies a premium, custom dark-theme wrapper via [docs/css/custom.css](docs/css/custom.css). 

### Key Design Enhancements
- **Ambient Glowing Background:** A fixed full-screen gradient background utilizing animated radial-gradients that scale and shift dynamically.
- **Glassmorphism:** Content cards (`.wy-nav-content`) use backdrops with heavy blur filters (`backdrop-filter: blur(12px)`), semi-transparent border borders (`rgba(255,255,255, 0.08)`), and soft depth shadows.
- **Modern Typography:** Custom font pairings using Google Fonts:
  - Header font: **Outfit** (clean geometric sans-serif)
  - Body font: **Inter** (highly legible system-style sans-serif)
  - Monospace font: **Fira Code** (beautiful coding ligatures for terminal output/configs)
- **Unified Sidebar Navigation**:
  - Set vertical menus and inactive navigation links to be transparent.
  - Active links (`.current`) and parent groups are clearly highlighted using indigo and cyan borders/glows without bringing in bright default backgrounds.
- **Premium Tables**:
  - Overridden default table layouts with rounded corners, custom padding, and solid/semitransparent header backgrounds.
  - Removed standard alternating striped row background colors in favor of a uniform, dark semitransparent container style with a subtle `:hover` row highlight.
- **Enhanced Admonitions (Alerts)**:
  - Custom border accents, neon left-highlight strips, and matching container fills for `note`, `info`, `warning`, `danger`, and `caution` alerts.
