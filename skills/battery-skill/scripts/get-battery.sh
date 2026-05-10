#!/data/data/com.termux/files/usr/bin/bash
# battery-skill: 获取电池状态
# 适用于华为 Mate 60 Pro + Termux + OpenClaw

# 获取电池状态
BATTERY=$(termux-battery-status 2>/dev/null)

if [ -z "$BATTERY" ]; then
    echo "❌ 获取电池状态失败"
    exit 1
fi

echo "🔋 电池状态："
echo "$BATTERY" | while read line; do
    echo "   $line"
done
