#!/data/data/com.termux/files/usr/bin/bash
# audio-skill: 录音并保存
# 适用于华为 Mate 60 Pro + Termux + OpenClaw

DURATION=${1:-10}  # 默认录制 10 秒
OUTPUT_DIR="/storage/emulated/0/Download"
FILENAME="audio_$(date +%Y%m%d_%H%M%S).wav"
OUTPUT_PATH="${OUTPUT_DIR}/${FILENAME}"

echo "🎤 开始录制 $DURATION 秒..."
termux-microphone-record -l "$OUTPUT_PATH" -d "$DURATION"

if [ -f "$OUTPUT_PATH" ]; then
    echo "✅ 录音已保存到 $OUTPUT_PATH"
    echo "文件大小: $(ls -lh "$OUTPUT_PATH" | awk '{print $5}')"
else
    echo "❌ 录音失败"
    exit 1
fi
