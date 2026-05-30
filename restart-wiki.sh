#!/bin/bash
# Script to restart the notes-wiki user service and verify its status.

set -e

echo "Reloading systemd user daemon..."
systemctl --user daemon-reload

echo "Restarting kron-notes-wiki.service..."
systemctl --user restart kron-notes-wiki.service

echo "Checking service status..."
systemctl --user status kron-notes-wiki.service --no-pager

echo "Service refreshed successfully."
