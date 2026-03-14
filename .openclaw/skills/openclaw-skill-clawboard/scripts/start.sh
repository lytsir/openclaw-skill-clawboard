#!/bin/bash
# 启动脚本

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
FRONTEND_DIR="$PROJECT_DIR/frontend"
PID_FILE="$PROJECT_DIR/.dashboard.pid"

# 检查是否已运行
if [ -f "$PID_FILE" ]; then
    PID=$(cat "$PID_FILE")
    if ps -p $PID > /dev/null 2>&1; then
        echo "⚠️  Dashboard 已在运行中 (PID: $PID)"
        echo "🌐 访问 http://localhost:3000"
        exit 0
    fi
fi

# 检查端口是否被占用
if lsof -Pi :3000 -sTCP:LISTEN -t >/dev/null 2>&1; then
    echo "⚠️  端口 3000 已被占用"
    echo "请先运行 /clawboard:stop 或手动停止"
    exit 1
fi

# 启动 Dashboard
cd "$FRONTEND_DIR"
echo "🏛️  启动 AI三省六部 像素运营指挥中心..."
echo "🌐  访问 http://localhost:3000"
echo ""

# 后台运行
npm run dev > /tmp/clawboard.log 2>&1 &
PID=$!
echo $PID > "$PID_FILE"

# 等待启动
sleep 3

if ps -p $PID > /dev/null 2>&1; then
    echo "✅ Dashboard 启动成功！"
    echo ""
    echo "📋 可用命令："
    echo "   /clawboard:open  - 在浏览器打开"
    echo "   /clawboard:stop  - 停止服务"
    echo "   /clawboard:status - 查看状态"
else
    echo "❌ 启动失败，查看日志："
    tail -20 /tmp/clawboard.log
    rm -f "$PID_FILE"
    exit 1
fi
