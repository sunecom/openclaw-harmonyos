# Audio Skill - 手机录音

当用户要求录音时，调用此脚本。

## 使用方法

执行命令：
```bash
bash ~/.openclaw/skills/audio-skill/scripts/record-audio.sh [duration]
```

参数：
- `duration`（可选）：录音时长（秒），默认 10 秒

输出：
录音保存在 `/storage/emulated/0/Download/audio_YYYYMMDD_HHMMSS.wav`

## 示例

默认 10 秒录音：
```bash
bash ~/.openclaw/skills/audio-skill/scripts/record-audio.sh
```

自定义 30 秒录音：
```bash
bash ~/.openclaw/skills/audio-skill/scripts/record-audio.sh 30
```

## 注意事项
- 需要 Termux:API 已安装并授权麦克风权限
- 录音格式为 WAV
- 适用于华为 Mate 60 Pro（HarmonyOS 4.2.0）

## 依赖
- Termux:API (`pkg install termux-api`)
- 麦克风权限已授予
