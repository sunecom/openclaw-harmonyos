# Cloud-Phone Synchronization Example

## Overview

This example demonstrates how the Cloud Node and Phone Node work together to create a seamless AI experience.

## Scenario: Photo Capture + Cloud Analysis

### Step 1: User Request
```
User (via QQ): "拍张照片，看看这朵花是什么？"
```

### Step 2: Cloud Node Receives Message
- Cloud Node (Alibaba Cloud) receives QQ message
- AI processes the request: "User wants to take a photo and identify the flower"

### Step 3: Cloud Node Routes to Phone Node
- Cloud Node forwards request to Phone Node via Gateway API
- Phone Node executes camera-skill

### Step 4: Phone Node Captures Photo
```bash
# Phone Node executes
~/.openclaw/skills/camera-skill/scripts/take-photo.sh 0

# Output:
# 拍照成功: /storage/emulated/0/Download/photo_20260510_103045.jpg
# 文件大小：19MB
```

### Step 5: Photo Sent to Cloud Node
- Phone Node uploads photo to Cloud Node
- Cloud Node processes with AI vision model

### Step 6: AI Analysis
```
AI: "这是一朵牡丹花，花期在 4-5 月，寓意富贵吉祥。"
```

### Step 7: Reply to User
```
Cloud Node → Phone Node → QQ Reply:
"这是一朵牡丹花 🌸，花期在 4-5 月，寓意富贵吉祥。"
```

## Scenario: Location-Based Automation

### Step 1: GPS Detection
```bash
# Phone Node runs location check every 5 minutes
~/.openclaw/skills/location-skill/scripts/get-location.sh

# Output:
# 📍 当前位置：纬度 31.2304, 经度 121.4737
```

### Step 2: Cloud Node Processes Location
- Cloud Node compares location with predefined zones
- Detects: "User arrived at office"

### Step 3: Automated Actions
```
Cloud Node → Update user status: "Working mode"
Cloud Node → Block non-urgent QQ messages
Cloud Node → Push only important emails
Cloud Node → Notify: "建国已进入工作模式"
```

## Scenario: Battery Monitoring

### Step 1: Battery Check
```bash
# Phone Node checks battery every 10 minutes
~/.openclaw/skills/battery-skill/scripts/get-battery.sh

# Output:
# 🔋 电池状态：
#    电量：85%
#    充电：是
#    温度：32.5°C
```

### Step 2: Cloud Node Decision
- If battery < 20%: Notify user to charge
- If battery > 90%: Continue normal operation
- If charging: Enable power-saving mode

## Implementation Code

### Cloud Node Configuration
```json
{
  "channels": {
    "qqbot": {
      "enabled": true,
      "appId": "1903822975",
      "token": "...",
      "secret": "..."
    }
  }
}
```

### Phone Node Configuration
```json
{
  "gateway": {
    "mode": "local",
    "port": 18789,
    "bind": "loopback"
  },
  "channels": {
    "qqbot": {
      "enabled": false
    }
  }
}
```

## Benefits

1. **Privacy**: Sensitive data (photos, location) stays on device
2. **Performance**: Heavy computation done on cloud
3. **Reliability**: Cloud node ensures 24/7 availability
4. **Flexibility**: Phone node can work offline for basic tasks

## Next Steps

- Add more hardware skills (sensor, notification, SMS)
- Implement frp/Tailscale for remote access
- Develop HarmonyOS native app for better integration
- Create commercial Skill framework for product delivery
