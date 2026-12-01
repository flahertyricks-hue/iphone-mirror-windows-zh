# 上游来源与项目定位

## 上游

- 仓库：[0xCodez/iphone-mirror-windows](https://github.com/0xCodez/iphone-mirror-windows)
- 本仓库的基础提交：`453a8db9fa5f4e5c8e5c43c62f6433a683501bd4`
- 上游许可证：GPL-3.0
- 上游最后提交：`453a8db Fix control edge cases found in review`（2026-11-08）

## 本仓库的定位

本仓库是上游项目的**中文纯投屏分支**，不是从零实现的项目。

核心的 AirPlay / FairPlay 协议、mDNS 广播、H.264/AAC 解码和音视频管线来自上游；本仓库主要做：

- 关闭键鼠控制，只保留投屏。
- 中文界面和中文文档。
- 精简顶部工具栏和右键菜单。
- 安装脚本、依赖和仓库文档整理。
- 许可证与第三方组件说明。

## 改动规模

以上游 `453a8db` 为基准，当前工作区大约有：

- 10 个已跟踪文件修改；
- 约 246 行新增、501 行删除；
- 其中 README 重写占比较大，核心 Python 代码改动约 100 行；
- 新增中文说明书、第三方许可证清单、更新记录和界面截图。

`video.py`、`audio.py`、FairPlay 核心实现没有被重写；`airplay.py` 只改了用户可见的错误提示。

## 发布原则

- 必须保留 GPL-3.0 `LICENSE` 和上游署名。
- 必须明确说明本项目基于上游修改，不能宣称完全原创。
- 如果发布二进制包，需要同时遵守 Qt/PySide6、FFmpeg 等第三方许可证。
- AirPlay/FairPlay 是 Apple 私有协议，公开分发存在法律灰区；不要声称获得 Apple 授权。
