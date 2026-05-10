# HarmonyOS Specific Optimization Guide

## Overview

HarmonyOS 4.2.0 (Hongmeng) has significant differences from standard Android in:
- Background process management (more aggressive)
- Permission controls (stricter)
- Memory scheduling (different algorithms)

This guide covers solutions for running OpenClaw on Huawei devices.

## Hardware Requirements

| Spec | Mate 60 Pro | Project Requirement |
|------|-------------|-------------------|
| CPU | Kirin 9000S (8-core) | ✅ Far exceeds minimum |
| RAM | 12GB | ✅ Scene 1 uses only ~500MB (4%) |
| Storage | 1TB (775GB available) | ✅ More than enough |
| System | HarmonyOS 4.2.0 | ✅ Supports Termux |
| Kernel | Linux 5.10.43 | ✅ Supports Node.js |

## Background Process Management

### Problem
HarmonyOS kills background processes aggressively to save battery.

### Solutions

#### 1. Termux:Boot Plugin
Auto-start OpenClaw on device boot:
```bash
# Install Termux:Boot plugin
pkg install termux-boot
```

#### 2. Wakelock Lock
Keep CPU awake while Gateway is running:
```bash
# Add to startup script
termux-wake-lock
```

#### 3. Battery Optimization Whitelist
Manual steps:
1. Settings → Battery → App Launch Management
2. Find Termux
3. Enable "Allow background activity"
4. Enable "Allow auto-start"

#### 4. Health Check Script
Create `/data/data/com.termux/files/usr/bin/check-gateway.sh`:
```bash
#!/data/data/com.termux/files/usr/bin/bash
HEALTH=$(curl -s http://127.0.0.1:18789/health)
if [ "$HEALTH" != '{"ok":true,"status":"live"}' ]; then
    echo "Gateway down, restarting..."
    pkill -f openclaw
    nohup openclaw gateway > /tmp/gateway.log 2>&1 &
fi
```

Run every 5 minutes via cron:
```bash
# Install cron
pkg install cron
# Add to crontab
*/5 * * * * /data/data/com.termux/files/usr/bin/check-gateway.sh
```

## Permission Management

### Camera Permission
1. Install Termux:API from F-Droid
2. Grant camera permission: Settings → Apps → Termux → Permissions → Camera → Allow
3. Test: `termux-camera-info`

### Microphone Permission
1. Grant microphone permission: Settings → Apps → Termux → Permissions → Microphone → Allow
2. Test: `termux-microphone-record --help`

### Location Permission
1. Grant location permission: Settings → Apps → Termux → Permissions → Location → Allow always
2. Test: `termux-location --help`

### Storage Permission
1. Grant storage permission: Settings → Apps → Termux → Permissions → Storage → Allow
2. Test: `ls /storage/emulated/0/Download/`

## HarmonyOS vs Standard Android

| Feature | Standard Android | HarmonyOS 4.2.0 |
|---------|-----------------|-----------------|
| Background killing | Moderate | Aggressive |
| Permission model | Standard Android | Stricter |
| Memory management | Standard | Custom algorithms |
| Termux support | ✅ Full | ✅ Partial (some APIs may differ) |
| Battery optimization | Standard | More aggressive |

## Known Issues

### Issue 1: Termux:API Camera Returns Empty
**Symptom**: `termux-camera-photo` returns empty file
**Solution**: Grant camera permission manually, restart Termux

### Issue 2: Gateway Crashes After Sleep
**Symptom**: Gateway works fine, crashes after phone sleeps
**Solution**: Enable wakelock + battery optimization whitelist

### Issue 3: Storage Path Not Accessible
**Symptom**: Cannot write to `/storage/emulated/0/Download/`
**Solution**: Grant storage permission, use Termux:API storage setup

## Performance Optimization

### Reduce Memory Usage
- Don't run local models (use cloud LLM)
- Close unnecessary apps
- Use `bind: "loopback"` instead of `bind: "all"`

### Reduce Battery Drain
- Disable local model inference
- Use cloud LLM only (API calls)
- Enable battery optimization whitelist
- Use Termux:Boot for auto-restart

## Security Considerations

### Token Authentication
Always use token authentication:
```json
{
  "auth": {
    "mode": "token",
    "allowInsecureAuth": true
  }
}
```

### Network Binding
Bind to loopback only (not exposed to network):
```json
{
  "gateway": {
    "bind": "loopback"
  }
}
```

### QQ Channel
Disable QQ channel on phone to avoid conflicts:
```json
{
  "channels": {
    "qqbot": {
      "enabled": false
    }
  }
}
```

## References

- [Termux Official Wiki](https://wiki.termux.com/wiki/Main_Page)
- [Termux:API Documentation](https://wiki.termux.com/wiki/Termux:API)
- [OpenClaw Documentation](https://docs.openclaw.ai)
- [HarmonyOS Developer Guide](https://developer.huawei.com/consumer/en/develop/harmonyos/)
