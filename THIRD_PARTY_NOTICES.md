# 第三方组件与许可证说明

本项目是 [0xCodez/iphone-mirror-windows](https://github.com/0xCodez/iphone-mirror-windows) 的修改版，整体按 **GPL-3.0** 发布。以下是项目使用或参考的主要开源组件。

> 许可证以各项目仓库和实际安装包中的原文为准；如果发布打包后的 exe，需要同时附上对应的第三方许可证文本和必要的源代码/链接。

## 直接依赖

| 组件 | 用途 | 许可证 |
|---|---|---|
| [PySide6 / Qt for Python](https://doc.qt.io/qtforpython-6/) | 窗口界面 | LGPL-3.0 / GPL-2.0 / GPL-3.0 / 商业许可 |
| [PyAV](https://github.com/PyAV-Org/PyAV) | 音视频解码封装 | BSD-3-Clause |
| [FFmpeg](https://ffmpeg.org/) | PyAV 使用的音视频底层库 | LGPL-2.1-or-later 或 GPL（取决于构建选项） |
| [python-zeroconf](https://github.com/python-zeroconf/python-zeroconf) | mDNS 服务广播 | LGPL-2.1-or-later |
| [cryptography](https://github.com/pyca/cryptography) | AES、Ed25519、X25519 | Apache-2.0 OR BSD-3-Clause |
| [numpy](https://numpy.org/) | 图像帧数据转换 | BSD-3-Clause（并包含其依赖的 0BSD、MIT、Zlib、CC0-1.0 等许可） |
| [sounddevice](https://github.com/spatialaudio/python-sounddevice) | 音频输出 | MIT |
| [pymobiledevice3](https://github.com/doronz88/pymobiledevice3) | 旧版 USB 控制辅助（当前版本未启用） | GPL-3.0-or-later |

## 协议参考与 FairPlay

| 项目 | 用途 | 许可证 |
|---|---|---|
| [UxPlay](https://github.com/FDH2/UxPlay) | AirPlay 接收器实现参考 | GPL-3.0 |
| [RPiPlay](https://github.com/FD-/RPiPlay) | AirPlay 接收器实现参考 | GPL-3.0（见上游仓库） |
| [shairplay](https://github.com/juhovh/shairplay) | AirPlay / RAOP 实现参考 | GPL-3.0（见上游仓库） |
| playfair | FairPlay SAP 实现，`iphone_mirror/fairplay/` 的来源 | GPL-3.0，见 `licenses/playfair-LICENSE.md` |

## 旧版键鼠控制相关

当前发布版只做投屏，以下组件对应的控制功能默认不启动：

| 项目 | 用途 | 许可证 |
|---|---|---|
| [Appium WebDriverAgent](https://github.com/appium/WebDriverAgent) | iOS 自动化控制服务 | BSD-3-Clause |
| [pymobiledevice3](https://github.com/doronz88/pymobiledevice3) | USB 连接与开发者服务 | GPL-3.0-or-later |

## 测试数据

FairPlay 已知答案测试向量参考了：

- [openairplay/airplay2-receiver](https://github.com/openairplay/airplay2-receiver)
- [omarroth/doubletake](https://github.com/omarroth/doubletake)

这些测试数据仅用于验证协议实现，具体许可请以对应上游仓库为准。

## 许可证兼容性说明

- 本项目整体为 **GPL-3.0**，与上述 GPL-3.0 组件兼容。
- PySide6/Qt 的 LGPL-3.0 选项与 GPL-3.0 组合时，需要保留 Qt 的版权声明和许可证，并满足 LGPL 对动态链接和替换库的要求；如果发布二进制包，请一并提供第三方许可证文本和获取对应源代码的方式。
- FFmpeg 的实际许可证取决于构建选项。PyAV 官方 wheel 可能捆绑 LGPL 或 GPL 构建的 FFmpeg，发布前应确认实际使用的二进制及其许可证。
- 本项目的 `LICENSE` 保留 GPL-3.0 官方英文原文；法律文本不翻译。
