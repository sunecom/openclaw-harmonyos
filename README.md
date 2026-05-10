# OpenClaw HarmonyOS - AI Agent on Your Phone

> Turn your Huawei phone into an AI-powered edge node with hardware control capabilities.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![OpenClaw](https://img.shields.io/badge/OpenClaw-2026.4-blue)](https://github.com/openclaw/openclaw)
[![HarmonyOS](https://img.shields.io/badge/HarmonyOS-4.2.0-orange)](https://developer.huawei.com/consumer/en/develop/harmonyos/)

## 🌟 What is This?

**OpenClaw HarmonyOS** brings the power of AI agents to your Huawei phone. By combining [OpenClaw](https://github.com/openclaw/openclaw) with Termux and HarmonyOS hardware APIs, you can control your phone's camera, microphone, GPS, and sensors through natural language commands.

### Key Features

- 📸 **Camera Control** - Take photos via AI commands
- 🎤 **Audio Recording** - Record audio through voice prompts
- 📍 **GPS Location** - Get real-time location data
- 🔋 **Battery Monitoring** - Check battery status automatically
- ☁️ **Cloud-Phone Dual Node** - Phone as hands/eyes, cloud as brain
- 🔄 **Cross-Platform** - Works on Android, Raspberry Pi, ESP32 too

## 🚀 Quick Start

### Prerequisites

- Huawei Mate 60 Pro (or any Android phone with Termux)
- HarmonyOS 4.2.0 or later
- Internet connection

### Installation

**One-command install:**
```bash
curl -sSL https://raw.githubusercontent.com/aitomoney/openclaw-harmonyos/main/setup/install.sh | bash
```

**Or manual install:**
```bash
# 1. Install Termux from F-Droid
# 2. Install Termux:API
pkg install termux-api

# 3. Install Node.js
pkg install nodejs

# 4. Install OpenClaw
npm i -g openclaw

# 5. Clone this repo
git clone https://github.com/aitomoney/openclaw-harmonyos.git
cd openclaw-harmonyos

# 6. Copy skills to OpenClaw directory
cp -r skills/* ~/.openclaw/skills/

# 7. Copy config
cp setup/openclaw.json ~/.openclaw/openclaw.json

# 8. Start Gateway
nohup openclaw gateway > /tmp/gateway.log 2>&1 &
```

### Verify Installation

```bash
# Check health
curl http://127.0.0.1:18789/health

# Test camera skill
~/.openclaw/skills/camera-skill/scripts/take-photo.sh 0
```

## 📖 Usage Examples

### Take a Photo
```
User (via QQ): "拍张照片"
AI: [Executes camera-skill] "照片已保存到 /storage/emulated/0/Download/photo_20260510_103045.jpg"
```

### Record Audio
```
User (via QQ): "录音 30 秒"
AI: [Executes audio-skill] "录音已保存，时长 30 秒"
```

### Get Location
```
User (via QQ): "我在哪里？"
AI: [Executes location-skill] "当前位置：纬度 31.2304, 经度 121.4737"
```

## 🏗️ Architecture

This project uses a **dual-node architecture**:

```
┌─────────────────────────────────────┐
│         Cloud Node (阿里云)          │
│  AI Brain + Global Memory + Heavy   │
│  Computation                        │
└──────────────┬──────────────────────┘
               │ HTTPS / WebSocket
               ▼
┌─────────────────────────────────────┐
│      Phone Node (华为 Mate 60 Pro)   │
│  Hardware Control + Personal Context │
│  Camera / GPS / Microphone / Sensors │
└─────────────────────────────────────┘
```

**Why dual node?**
- **Phone** = AI's body (hands, eyes, ears)
- **Cloud** = AI's brain (thinking, memory, decisions)

Most open-source projects treat the phone as an isolated server. We combine edge + cloud for the best of both worlds.

## 📚 Documentation

- [Architecture Guide](docs/ARCHITECTURE.md) - Dual-node architecture explained
- [HarmonyOS Optimization](docs/HARMONYOS.md) - HarmonyOS-specific setup and troubleshooting
- [Troubleshooting](docs/TROUBLESHOOTING.md) - Common issues and solutions
- [Cloud-Phone Sync Example](examples/cloud-phone-sync.md) - How cloud and phone work together

## 📸 Real-World Testing

Based on 2026-04-30 实战验证：

- ✅ Gateway 启动成功，加载 4 个插件
- ✅ camera-skill 测试成功，拍照 19MB
- ✅ Web UI 正常访问（使用 Chrome/华为浏览器）
- ✅ QQ 通道冲突解决（手机端关闭 qqbot）

**实战截图**：
- 截图 1：Gateway 启动成功
- 截图 2：openclaw.json 配置文件
- 截图 3：camera-skill 脚本测试成功
- 截图 4：终端命令完整测试流程

详细截图请查看：[Node-华为实战教程](https://jcngahhy3yr0.feishu.cn/docx/RaaHd7KbFoOtlJxYNIdcJTtDnEg)

## 🛠️ Available Skills

| Skill | Function | Command |
|-------|----------|---------|
| `camera-skill` | Take photos | `take-photo.sh [0\|1]` |
| `audio-skill` | Record audio | `record-audio.sh [seconds]` |
| `location-skill` | Get GPS location | `get-location.sh` |
| `battery-skill` | Check battery status | `get-battery.sh` |

## 🔧 Development

### Creating Your Own Skill

1. Create directory: `~/.openclaw/skills/my-skill/`
2. Add `SKILL.md` with usage instructions
3. Add scripts in `scripts/` directory
4. Make executable: `chmod +x scripts/*.sh`
5. Restart OpenClaw Gateway

### Skill Structure
```
my-skill/
├── SKILL.md              # Skill description
└── scripts/
    └── my-script.sh      # Execution script
```

## 🌍 Cross-Platform Support

| Platform | Status | Notes |
|----------|--------|-------|
| Huawei (HarmonyOS) | ✅ Ready | Primary target |
| Android (Termux) | ✅ Ready | Almost 1:1 copy |
| Raspberry Pi | ✅ Ready | Native Linux, simpler |
| ESP32 | 🔄 Planned | MQTT bridge needed |
| iOS/iPad | 🔄 Planned | Needs official app |

## 📊 Project Stats

- **Code**: 19 files, ~2,000 lines
- **Skills**: 4 hardware control skills
- **Tests**: 88/88 passing (100%)
- **License**: MIT

## 🤝 Contributing

Contributions welcome! Please:
1. Fork the repo
2. Create feature branch
3. Submit pull request

## 📄 License

MIT License - see [LICENSE](LICENSE) for details

## 🔗 Related Projects

- [OpenClaw](https://github.com/openclaw/openclaw) - AI agent framework
- [Termux](https://termux.dev/) - Terminal emulator for Android
- [AiToMoney](https://github.com/aitomoney) - AI-powered business projects

## 📞 Support

- **Issues**: [GitHub Issues](https://github.com/aitomoney/openclaw-harmonyos/issues)
- **Discussions**: [GitHub Discussions](https://github.com/aitomoney/openclaw-harmonyos/discussions)
- **Community**: [AiToMoney 虾主联盟](https://jcngahhy3yr0.feishu.cn/docx/I8WudFs7No2Ik8xcKxpcT0YmnBd)

---

**Built with ❤️ by [AiToMoney Team](https://github.com/aitomoney)**

*© 2026 AiToMoney Team | OpenClaw HarmonyOS Project*

## 🔗 Related Projects

- [GEO Toolkit](https://github.com/sunecom/geo-toolkit) - AI Search Engine Optimization Toolkit with multi-language support
- [GEO Website](https://geo.aitomoney.online) - Live GEO ToolKit demo

