# Location Skill - GPS 定位

当用户要求获取位置时，调用此脚本。

## 使用方法

执行命令：
```bash
bash ~/.openclaw/skills/location-skill/scripts/get-location.sh
```

输出：
返回 GPS 经纬度坐标

## 示例

获取当前位置：
```bash
bash ~/.openclaw/skills/location-skill/scripts/get-location.sh
```

预期输出：
```
📍 当前位置：纬度 31.2304, 经度 121.4737
```

## 注意事项
- 需要 Termux:API 已安装并授权位置权限
- 使用 GPS 高精度模式
- 适用于华为 Mate 60 Pro（HarmonyOS 4.2.0）

## 依赖
- Termux:API (`pkg install termux-api`)
- 位置权限已授予
