#!/bin/bash

# Refresh the notes-wiki user service to apply configuration or content changes.

echo "Reloading systemd user daemon..."
systemctl --user daemon-reload

echo "Restarting kron-notes-wiki.service..."
systemctl --user restart kron-notes-wiki.service

echo "Service refreshed successfully."
