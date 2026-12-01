# 更新记录

## 0.1.0（首个公开整理版）

### 产品

- 当前版本只做投屏，关闭键鼠控制入口，不启动 USB 控制、WebDriverAgent 或相关辅助进程。
- 顶部工具栏精简为“窗口置顶 / 最小化 / 关闭”，去掉手形按钮和 Home 圆钮。
- 右键菜单改为纯投屏功能：置顶、声音、窗口大小、保存截图、重命名电脑、打开日志、退出。
- 窗口界面、提示、锁定页、错误框、重命名对话框、托盘菜单全部中文化。
- 截图默认保存到 `图片\iPhone 投屏`。

### 工程与文档

- 重写中文 `README.md`，新增 `使用说明.md`、`THIRD_PARTY_NOTICES.md`。
- 新增 `requirements-control.txt`；默认 `requirements.txt` 只保留投屏所需依赖。
- 安装脚本和启动脚本中文化，快捷方式统一命名为“iPhone 投屏”。
- 补充 `.gitignore`，排除本地设置、日志、截图和虚拟环境。
- 新增 `UPSTREAM.md`，记录上游仓库、基础提交和本仓库定位。
- 新增 `docs/screenshot.png`，使用本地模式生成，不含真实设备和个人信息。

### 未改动

- AirPlay / FairPlay 协议实现、mDNS 广播、H.264/AAC 解码和 `video.py` / `audio.py` 的核心逻辑来自上游，本版本没有重写。
- 因此本项目应描述为“基于上游的中文纯投屏分支”，而不是“从零实现的原创项目”。

### 已知限制

- AirPlay 镜像通常为 1080p / 60fps；修改 `settings.json` 的 `fps` 不会稳定突破 60fps。
- 不支持 DRM 内容、120fps 投屏和键鼠控制。
- 公开分发涉及 Apple AirPlay/FairPlay 私有协议，存在法律灰区，详见 README 免责声明。
