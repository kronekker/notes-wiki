# Notes Wiki (MkDocs)

This documentation system itself, built with MkDocs and served locally.

[Public interface](https://notes.kronekker.ai)

[Local interface](http://localhost:8001/)

## systemd service

The wiki is managed as a systemd user service.

``` ini
# /home/danielbellard/.config/systemd/user/kron-notes-wiki.service
[Unit]
Description=Kells System Notes Wiki (MkDocs)
After=network.target

[Service]
Type=simple
WorkingDirectory=/home/danielbellard/notes-wiki
ExecStart=/home/danielbellard/.local/bin/mkdocs serve -a localhost:8001 -t readthedocs
Restart=always
RestartSec=5

[Install]
WantedBy=default.target
```

## Usage

The service is configured to automatically build and serve the documentation whenever changes are detected in the `docs/` directory.

``` bash
# Check service status
systemctl --user status kron-notes-wiki.service

# Restart the service
systemctl --user restart kron-notes-wiki.service
```

## install process

``` bash
# Install MkDocs with the ReadTheDocs theme
pip install mkdocs mkdocs-readthedocs
```
