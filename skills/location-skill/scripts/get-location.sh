#!/data/data/com.termux/files/usr/bin/bash
# location-skill: 获取 GPS 位置
# 适用于华为 Mate 60 Pro + Termux + OpenClaw

# 获取 GPS 位置（高精度模式）
LOCATION=$(termux-location -p gps -r high 2>/dev/null)

if [ -z "$LOCATION" ]; then
    echo "❌ 获取位置失败，请检查定位权限"
    exit 1
fi

echo "📍 当前位置：$LOCATION"
