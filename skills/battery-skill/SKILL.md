# Battery Skill - 电池状态

当用户要求查看电池状态时，调用此脚本。

## 使用方法

执行命令：
```bash
bash ~/.openclaw/skills/battery-skill/scripts/get-battery.sh
```

输出：
返回电池电量百分比、充电状态、温度等信息

## 示例

获取电池状态：
```bash
bash ~/.openclaw/skills/battery-skill/scripts/get-battery.sh
```

预期输出：
```
🔋 电池状态：
   电量：85%
   充电：是
   温度：32.5°C
```

## 注意事项
- 需要 Termux:API 已安装
- 适用于华为 Mate 60 Pro（HarmonyOS 4.2.0）

## 依赖
- Termux:API (`pkg install termux-api`)
