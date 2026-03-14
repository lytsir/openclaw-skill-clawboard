#!/bin/bash
# openclaw-skill-clawboard 安装脚本

set -e

echo "🏛️ 正在安装 AI三省六部 像素运营指挥中心..."

# 获取脚本所在目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
FRONTEND_DIR="$PROJECT_DIR/frontend"

# 检查 Node.js
if ! command -v node &> /dev/null; then
    echo "❌ Node.js 未安装，请先安装 Node.js"
    exit 1
fi

# 检查 npm
if ! command -v npm &> /dev/null; then
    echo "❌ npm 未安装"
    exit 1
fi

# 安装前端依赖
echo "📦 安装前端依赖..."
cd "$FRONTEND_DIR"
npm install

echo ""
echo "✅ 安装完成！"
echo ""
echo "📋 接下来请运行以下命令启动："
echo "   /clawboard:start"
echo ""
echo "或者手动启动："
echo "   cd $FRONTEND_DIR && npm run dev"
echo ""
echo "然后在浏览器打开: http://localhost:3000"
