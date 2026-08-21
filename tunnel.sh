#!/bin/bash
# Auto-reconnect serveo tunnel
echo "[Tunnel] Starting auto-reconnect loop..."
while true; do
  echo "[Tunnel] Connecting to serveo..."
  ssh -o StrictHostKeyChecking=no \
      -o ServerAliveInterval=20 \
      -o ServerAliveCountMax=3 \
      -o ExitOnForwardFailure=yes \
      -R 80:localhost:3000 serveo.net 2>&1
  echo "[Tunnel] Disconnected — reconnecting in 3s..."
  sleep 3
done
