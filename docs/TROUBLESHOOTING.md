# Troubleshooting Guide

## Gateway Startup Issues

| Symptom | Possible Cause | Solution |
|---------|---------------|----------|
| `port not found` | Port already in use | `netstat -tlnp | grep 18789`, kill the process |
| `bind failed` | Wrong bind config | Change to `"bind": "loopback"` |
| Process crashes immediately | JSON syntax error in config | `cat ~/.openclaw/openclaw.json` to check syntax |
| Gateway starts but Web UI blank | Quark browser compatibility | Use Chrome or Huawei default browser |
| 401 Unauthorized | Wrong token | Check auth token in config file |
| Page loads but no response | Gateway not fully started | Wait 3 seconds after startup |

## Camera Skill Issues

| Symptom | Possible Cause | Solution |
|---------|---------------|----------|
| `command not found` | Termux:API not installed | `pkg install termux-api` |
| Permission denied | Camera permission not granted | Settings → Apps → Termux → Permissions → Camera |
| File cannot be written | Storage permission issue | Ensure output path has write permission |
| Photo size 0 bytes | Camera permission not granted properly | Re-grant camera permission, restart Termux |

## QQ Message Issues

| Symptom | Possible Cause | Solution |
|---------|---------------|----------|
| Messages intercepted by cloud | Two instances competing for QQ | Disable QQ channel on phone: `"qqbot": {"enabled": false}` |
| Gateway not connected | Wrong bind config | Change to `"bind": "loopback"` |
| Token expired | QQ Bot Token invalid | Re-obtain Token from QQ Open Platform |
| QQ channel conflict | Same appId on cloud and phone | Use different appId or disable phone QQ |

## Web UI Issues

| Symptom | Possible Cause | Solution |
|---------|---------------|----------|
| Connection timeout | Gateway not running | Check with `curl http://127.0.0.1:18789/health` |
| Quark browser blank screen | Browser compatibility | Use Chrome or Huawei default browser |
| 401 Unauthorized | Wrong token | Check auth token in config file |
| Page loads but no response | Gateway not fully started | Wait 3 seconds after startup |

## HarmonyOS Specific Issues

### Background Killing

HarmonyOS 4.2.0 aggressively kills background processes. Solutions:

1. **Termux:Boot Plugin**: Auto-start on boot
2. **Wakelock Lock**: Keep CPU awake
3. **Battery Optimization Whitelist**: Settings → Battery → App Launch Management
4. **Health Check Script**: Check Gateway status every 5 minutes

### Permission Issues

HarmonyOS has stricter permission controls than standard Android:

1. Grant all Termux:API permissions manually
2. Check "Display over other apps" permission
3. Ensure storage permission is granted

### Browser Compatibility

- **Quark browser**: May show blank screen
- **Solution**: Use Chrome or Huawei default browser
- **Web UI URL**: `http://127.0.0.1:18789`

## Quick Commands

```bash
# Start Gateway
nohup openclaw gateway > /data/data/com.termux/files/usr/tmp/gateway.log 2>&1 &

# Stop Gateway
pkill -f openclaw

# View logs
tail -f /data/data/com.termux/files/usr/tmp/gateway.log

# Health check
curl -s http://127.0.0.1:18789/health

# Test camera
~/.openclaw/skills/camera-skill/scripts/take-photo.sh 0

# Check file size
ls -lh /storage/emulated/0/Download/photo_*.jpg
```

## File Paths

| File | Path |
|------|------|
| Config file | `~/.openclaw/openclaw.json` |
| Camera skill script | `~/.openclaw/skills/camera-skill/scripts/take-photo.sh` |
| SKILL.md | `~/.openclaw/skills/camera-skill/SKILL.md` |
| Gateway log | `/data/data/com.termux/files/usr/tmp/gateway.log` |
| Photo output | `/storage/emulated/0/Download/` |

## Real-World Testing Results

Based on 2026-04-30实战验证：

- ✅ Gateway 启动成功，加载 4 个插件
- ✅ camera-skill 测试成功，拍照 19MB
- ✅ Web UI 正常访问（使用 Chrome/华为浏览器）
- ✅ QQ 通道冲突解决（手机端关闭 qqbot）

## References

- [Termux Official Wiki](https://wiki.termux.com/wiki/Main_Page)
- [Termux:API Documentation](https://wiki.termux.com/wiki/Termux:API)
- [OpenClaw Documentation](https://docs.openclaw.ai)
- [HarmonyOS Developer Guide](https://developer.huawei.com/consumer/en/develop/harmonyos/)
