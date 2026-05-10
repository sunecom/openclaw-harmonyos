#!/data/data/com.termux/files/usr/bin/bash
# 一键安装脚本：OpenClaw + Termux Hardware Skills
# 适用于华为 Mate 60 Pro + HarmonyOS 4.2.0
# 基于 2026-04-30 实战验证

echo "🚀 开始安装 OpenClaw Termux Hardware Skills..."

# 1. 更新包管理器
echo "📦 更新包管理器..."
pkg update && pkg upgrade -y

# 2. 安装 Termux:API
echo "📱 安装 Termux:API..."
pkg install termux-api -y

# 3. 安装 Node.js
echo "🟢 安装 Node.js..."
pkg install nodejs -y

# 4. 安装 OpenClaw
echo "🦅 安装 OpenClaw..."
npm i -g openclaw

# 5. 创建 Skill 目录
echo "📁 创建 Skill 目录..."
mkdir -p ~/.openclaw/skills/camera-skill/scripts
mkdir -p ~/.openclaw/skills/audio-skill/scripts
mkdir -p ~/.openclaw/skills/location-skill/scripts
mkdir -p ~/.openclaw/skills/battery-skill/scripts

# 6. 复制 Skill 文件
echo "📋 复制 Skill 文件..."
SKILLS_DIR="$(dirname "$0")/../skills"
cp -r "$SKILLS_DIR"/* ~/.openclaw/skills/

# 7. 添加执行权限
echo "🔐 添加执行权限..."
chmod +x ~/.openclaw/skills/*/scripts/*.sh

# 8. 复制配置文件
echo "⚙️  配置 OpenClaw..."
cp "$(dirname "$0")/openclaw.json" ~/.openclaw/openclaw.json

# 9. 验证安装
echo "✅ 验证安装..."
echo "   Node.js: $(node --version)"
echo "   OpenClaw: $(openclaw --version)"
echo "   Termux:API: 已安装"

# 10. 测试 camera-skill
echo "📸 测试 camera-skill..."
~/.openclaw/skills/camera-skill/scripts/take-photo.sh 0

# 11. 启动 Gateway
echo "🌐 启动 Gateway..."
pkill -f openclaw
nohup openclaw gateway > /data/data/com.termux/files/usr/tmp/gateway.log 2>&1 &
sleep 3

# 12. 验证 Gateway
echo "🔍 验证 Gateway..."
HEALTH=$(curl -s http://127.0.0.1:18789/health)
if [ "$HEALTH" = '{"ok":true,"status":"live"}' ]; then
    echo "   ✅ Gateway 启动成功！"
else
    echo "   ❌ Gateway 启动失败，请查看日志："
    cat /data/data/com.termux/files/usr/tmp/gateway.log
fi

echo ""
echo "🎉 安装完成！"
echo ""
echo "📖 使用说明："
echo "   启动 Gateway: nohup openclaw gateway > /tmp/gateway.log 2>&1 &"
echo "   健康检查: curl http://127.0.0.1:18789/health"
echo "   查看日志: tail -f /tmp/gateway.log"
echo "   Web UI: http://127.0.0.1:18789 (使用 Chrome/华为浏览器)"
echo ""
echo "🔗 更多文档: https://github.com/aitomoney/openclaw-harmonyos"
