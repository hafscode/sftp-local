#!/usr/bin/env bash
# ===================================================
# ShareDrive Local LAN - Shutdown Script (Bash)
# ===================================================

cd "$(dirname "$0")"

echo "=================================================="
echo "🛑 Stopping ShareDrive Local LAN Application..."
echo "=================================================="

PORT=$(node -p "require('./config.json').port||2323" 2>/dev/null || echo 2323)

# Find PID listening on configured port
PID=$(netstat -ano 2>/dev/null | grep ":$PORT" | grep "LISTENING" | awk '{print $5}' | head -n 1)

if [ -n "$PID" ]; then
  echo "Found running server PID: $PID. Terminating process..."
  taskkill //F //PID $PID 2>/dev/null || kill -9 $PID 2>/dev/null
  echo "✅ Server successfully stopped."
else
  echo "ℹ️ Server is not currently running on port $PORT."
fi
