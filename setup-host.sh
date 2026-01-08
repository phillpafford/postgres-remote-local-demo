#!/usr/bin/env bash
set -e

HOSTNAME="fake-remote-db.local"
IP="127.0.0.1"

# Check if the hostname is already in /etc/hosts
if grep -q "$HOSTNAME" /etc/hosts; then
    echo "Hostname '$HOSTNAME' already exists in /etc/hosts."
else
    echo "Requesting sudo permissions to update /etc/hosts..."
    # Append the line safely
    echo "$IP $HOSTNAME" | sudo tee -a /etc/hosts > /dev/null
    echo "Added '$HOSTNAME' pointing to $IP."
fi