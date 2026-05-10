# Camera Skill - 手机拍照

当用户要求拍照时，调用此脚本。

## 使用方法

执行命令：
```bash
bash ~/.openclaw/skills/camera-skill/scripts/take-photo.sh [camera_id]
```

参数：
- `camera_id`（可选）：`0`=后置摄像头（默认），`1`=前置摄像头

输出：
照片保存在 `/storage/emulated/0/Download/photo_YYYYMMDD_HHMMSS.jpg`

## 示例

后置拍照：
```bash
bash ~/.openclaw/skills/camera-skill/scripts/take-photo.sh 0
```

前置自拍：
```bash
bash ~/.openclaw/skills/camera-skill/scripts/take-photo.sh 1
```

## 注意事项
- 需要 Termux:API 已安装并授权相机权限
- 适用于华为 Mate 60 Pro（HarmonyOS 4.2.0）
- 照片大小约 19-20MB

## 依赖
- Termux:API (`pkg install termux-api`)
- 相机权限已授予
