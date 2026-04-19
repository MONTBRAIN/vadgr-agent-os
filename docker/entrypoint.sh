#!/usr/bin/env bash
set -euo pipefail

export DISPLAY="${DISPLAY:-:0}"

# Start virtual display
Xvfb "$DISPLAY" -screen 0 "${SCREEN_GEOMETRY:-1920x1080x24}" &
XVFB_PID=$!

# Give X a moment to come up
sleep 1

# Start AT-SPI bus (needed for accessibility tree)
dbus-launch >/dev/null 2>&1 || true
/usr/libexec/at-spi-bus-launcher --launch-immediately >/dev/null 2>&1 &

# Start window manager
openbox &

# Optional VNC for debugging (when VNC_ENABLE=1)
if [ "${VNC_ENABLE:-0}" = "1" ]; then
  x11vnc -display "$DISPLAY" -forever -nopw -rfbport 5900 &
fi

# Trap SIGTERM so we shut down gracefully
trap 'kill "$XVFB_PID" 2>/dev/null || true' TERM INT

# Launch MCP server (exec so signals propagate)
exec vadgr-cua "$@"
