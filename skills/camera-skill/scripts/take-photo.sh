#!/data/data/com.termux/files/usr/bin/bash
# camera-skill: 拍照并保存
# 适用于华为 Mate 60 Pro + Termux + OpenClaw
# 基于 2026-04-30 实战验证

CAMERA_ID=${1:-0}
OUTPUT_DIR="/storage/emulated/0/Download"
FILENAME="photo_$(date +%Y%m%d_%H%M%S).jpg"
OUTPUT_PATH="${OUTPUT_DIR}/${FILENAME}"

# 执行拍照
termux-camera-photo -c "$CAMERA_ID" "$OUTPUT_PATH"

if [ -f "$OUTPUT_PATH" ]; then
    echo "拍照成功: $OUTPUT_PATH"
    echo "文件大小: $(ls -lh "$OUTPUT_PATH" | awk '{print $5}')"
else
    echo "拍照失败"
    exit 1
fi

# 预期输出示例：
# 拍照成功: /storage/emulated/0/Download/photo_20260430_180209.jpg
# 文件大小：19M
