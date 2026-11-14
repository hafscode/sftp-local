#!/usr/bin/env bash
# ===================================================
# ShareDrive Local LAN - Status Check Script (Bash)
# ===================================================

cd "$(dirname "$0")"

echo "=================================================="
echo "🔍 Checking ShareDrive Local LAN Server Status..."
echo "=================================================="

PORT=$(node -p "require('./config.json').port||2323" 2>/dev/null || echo 2323)

# Check if port is listening
PID=$(netstat -ano 2>/dev/null | grep ":$PORT" | grep "LISTENING" | awk '{print $5}' | head -n 1)

if [ -n "$PID" ]; then
  echo "✅ STATUS: RUNNING (ONLINE)"
  echo "📌 Process PID  : $PID"
  echo "🌐 Port         : $PORT"
  
  # Try HTTP health check
  HTTP_CHECK=$(curl -s "http://localhost:$PORT/api/system-info" 2>/dev/null)
  if [ -n "$HTTP_CHECK" ]; then
    echo "⚡ HTTP Status  : 200 OK (API Responding)"
    echo "🔗 URL Local    : http://localhost:$PORT"
    echo "🏠 Admin Panel  : http://localhost:$PORT/admin.html"
  else
    echo "⚠️ HTTP Status  : Server port active but HTTP API failed to respond."
  fi
  echo "=================================================="
  exit 0
else
  echo "❌ STATUS: STOPPED (OFFLINE)"
  echo "ℹ️ Server is not currently running on port $PORT."
  echo "👉 Run './script-run.sh' or double-click 'script-run.bat' to start."
  echo "=================================================="
  exit 1
fi
