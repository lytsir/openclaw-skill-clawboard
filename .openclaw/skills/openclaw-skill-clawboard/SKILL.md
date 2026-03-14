---
name: openclaw-skill-clawboard
description: AI三省六部·像素风格运营指挥中心 - 启动一个交互式像素风格Dashboard，实时监控和控制AI自媒体运营。支持9大Agent状态监控、太极八卦数据看板、实时聊天交互。无为而治的自媒体一人公司操作系统。
homepage: https://github.com/liangyongqiang89/openclaw-skill-clawboard
user-invocable: true
metadata:
  version: "1.0.0"
  openclaw:
    os: ["darwin", "linux", "win32"]
---

# 🏛️ AI三省六部·像素运营指挥中心

启动一个**像素风格的交互式Dashboard**，用于监控和控制AI自媒体运营系统。

## 🎯 什么时候用

- 需要可视化监控AI Agent工作状态时
- 想用漂亮的像素风格UI与AI系统交互时
- 需要查看9大Agent（房玄龄、魏征、杜如晦等）工作状态时
- 想启动"无为而治"的自媒体运营系统时

## ⚡ 快速开始

### 第一次使用

```bash
# 安装依赖并启动 Dashboard
/clawboard:install
```

### 日常使用

```bash
# 启动像素指挥中心
/clawboard:start

# 查看当前状态
/clawboard:status

# 停止服务
/clawboard:stop

# 查看帮助
/clawboard:help
```

## 📋 可用命令

| 命令 | 功能 |
|------|------|
| `/clawboard:install` | 安装依赖并初始化 |
| `/clawboard:start` | 启动像素Dashboard |
| `/clawboard:stop` | 停止Dashboard服务 |
| `/clawboard:status` | 查看运行状态 |
| `/clawboard:open` | 在浏览器中打开Dashboard |
| `/clawboard:help` | 显示帮助信息 |

## 🎨 功能特性

### 1. 太极八卦看板
- 中心旋转太极图
- 8卦位对应9大Agent
- 实时数据展示

### 2. Agent状态监控
- **房玄龄** (中书省·战略官)
- **魏征** (门下省·风控官)
- **杜如晦** (尚书省·COO)
- **宋璟** (吏部·合作官)
- **刘晏** (户部·财务官)
- **张说** (礼部·内容官)
- **李靖** (兵部·增长官)
- **狄仁杰** (刑部·法务官)
- **阎立德** (工部·技术官)

### 3. 实时聊天
- 像素打字机效果
- Agent工作日志实时显示
- 操作记录追踪

### 4. 彩蛋
- 🐱 缅因猫（工部监工）
- 🐶 泰迪狗（礼部陪写）

## 🔧 技术细节

- **前端**: Next.js 14 + Tailwind CSS
- **端口**: localhost:3000
- **通信**: HTTP API 与OpenClaw交互
- **风格**: 赛博国风像素艺术

## 📁 项目结构

```
openclaw-skill-clawboard/
├── .openclaw/
│   └── skills/
│       └── openclaw-skill-clawboard/
│           ├── SKILL.md           # 技能定义
│           └── scripts/           # 辅助脚本
├── frontend/                       # Next.js Dashboard
│   ├── app/
│   ├── components/
│   └── package.json
├── scripts/
│   ├── install.sh                 # 安装脚本
│   ├── start.sh                   # 启动脚本
│   └── stop.sh                    # 停止脚本
└── README.md
```

## 🚀 安装说明

1. 在OpenClaw中运行: `/skill install https://github.com/liangyongqiang89/openclaw-skill-clawboard`
2. 等待安装完成
3. 运行 `/clawboard:start` 启动Dashboard

或者手动安装：

```bash
cd ~/.openclaw/skills
git clone https://github.com/liangyongqiang89/openclaw-skill-clawboard.git
cd openclaw-skill-clawboard/frontend
npm install
npm run dev
```

## 📖 详细文档

见 [README.md](./README.md)

## 🤝 贡献

欢迎提交 Issue 和 PR！

## 📄 许可证

MIT License
