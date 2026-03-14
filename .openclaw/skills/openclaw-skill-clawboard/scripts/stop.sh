#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
PID_FILE="$PROJECT_DIR/.dashboard.pid"

if [ -f "$PID_FILE" ]; then
    PID=$(cat "$PID_FILE")
    if ps -p $PID > /dev/null 2>&1; then
        kill $PID
        echo "✅ Dashboard 已停止 (PID: $PID)"
    fi
    rm -f "$PID_FILE"
fi

# 强制杀死可能残留的进程
pkill -f "next-server" || true
pkill -f "next dev" || true

# 释放端口
lsof -ti:3000 | xargs kill -9 2>/dev/null || true

echo "🛑 服务已停止"
