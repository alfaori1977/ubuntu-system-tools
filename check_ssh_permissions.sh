#!/bin/bash

# Script to fix SSH directory and file permissions

SSH_DIR="$HOME/.ssh/"

echo "Fixing SSH permissions for: $SSH_DIR"

# Check if .ssh directory exists
if [ ! -d "$SSH_DIR" ]; then
    echo "Error: $SSH_DIR directory does not exist!"
    exit 1
fi

# Fix .ssh directory permissions (700 = rwx for owner only)
echo "Setting $SSH_DIR to 700..."
chmod 700 "$SSH_DIR"

# Fix private key permissions (600 = rw for owner only)
echo "Setting private keys to 600..."
echo find "$SSH_DIR" -type f \( -name "id_*" ! -name "*.pub" \)
find "$SSH_DIR" -type f \( -name "id_*" ! -name "*.pub" \) -exec chmod 600 {} \;

# Fix public key permissions (644 = rw for owner, r for others)
echo "Setting public keys to 644..."
find "$SSH_DIR" -type f -name "*.pub" -exec chmod 644 {} \;

# Fix known_hosts, authorized_keys, and config (600)
echo "Setting known_hosts, authorized_keys, and config to 600..."
for file in known_hosts authorized_keys config; do
    if [ -f "$SSH_DIR/$file" ]; then
        chmod 600 "$SSH_DIR/$file"
        echo "  - Fixed $file"
    fi
done

# Fix known_hosts.old if it exists
if [ -f "$SSH_DIR/known_hosts.old" ]; then
    chmod 600 "$SSH_DIR/known_hosts.old"
    echo "  - Fixed known_hosts.old"
fi

echo ""
echo "Done! SSH permissions fixed."
echo ""
echo "Current permissions:"
ls -la "$SSH_DIR"
