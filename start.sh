#!/bin/bash
set -e

KEY_FILE="/root/.ssh/authorized_keys"
SSH_DIR="/root/.ssh"
SSH_KEY="${CLE_NICOLAS:-}"

mkdir -p "$SSH_DIR"
chmod 700 "$SSH_DIR"
touch "$KEY_FILE"

if [ -n "$SSH_KEY" ]; then
  printf '%s\n' "$SSH_KEY" > "$KEY_FILE"
  chmod 600 "$KEY_FILE"
fi

exec /usr/sbin/sshd -D