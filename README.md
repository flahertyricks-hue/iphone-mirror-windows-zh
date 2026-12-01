# iPhone 投屏（Windows）

把 iPhone 画面通过 AirPlay 投到 Windows 的小工具。窗口是无边框、圆角、iPhone 形状，默认置顶，可以拖动、缩放和截图。

**当前版本只做投屏，不做鼠标和键盘控制，也不需要开发者模式或 WebDriverAgent。**

**说明：这是上游项目的非官方分支，不是从零实现的原创项目；核心协议和解码代码来自上游。**

> 本项目基于开源项目 [0xCodez/iphone-mirror-windows](https://github.com/0xCodez/iphone-mirror-windows)（GPL-3.0）修改，按 GPL-3.0 继续开源。

![中文界面截图](docs/screenshot.png)

> 截图是本地模式下的中文界面，底部回环地址是本地测试用的，不会出现在正常投屏中。

## 与上游的差异

本仓库不是从零实现，核心的 AirPlay / FairPlay 协议、H.264/AAC 解码和 mDNS 广播来自上游项目。本仓库主要做产品化和整理：

- 关闭并移除当前版本不使用的键鼠控制入口，只保留纯投屏。
- 顶部工具栏精简为“置顶 / 最小化 / 关闭”，去掉手形和 Home 圆钮。
- 窗口、右键菜单、提示、错误框、重命名对话框、托盘菜单全部中文化。
- 重写中文 README、使用说明，新增第三方许可证清单。
- 默认依赖移除旧版控制使用的 `pymobiledevice3`，需要调试旧控制时再安装 `requirements-control.txt`。
- 修正安装脚本，快捷方式统一命名为“iPhone 投屏”。

详细改动见 [CHANGELOG.md](CHANGELOG.md)，上游版本和差异说明见 [UPSTREAM.md](UPSTREAM.md)。

## 功能

- **AirPlay 无线投屏**：iPhone 不需要安装 App，也不需要插线。
- **声音**：iPhone 的声音会从电脑播放。
- **iPhone 形状窗口**：无边框、圆角，默认置顶，可拖动、缩放，会记住位置。
- **自动旋转**：iPhone 横屏时窗口跟着旋转。
- **截图**：右键保存当前画面为 PNG。
- **中文界面**：窗口、右键菜单、提示、错误框和安装脚本均为中文。
- **单实例**：重复启动只会把已有窗口带到前台。

## 系统要求

- Windows 10 或 Windows 11
- [Python](https://www.python.org/downloads/) 3.11 或更高版本，安装时勾选 **Add python.exe to PATH**
- iPhone 和电脑连接同一个 Wi-Fi，建议 5GHz 或 Wi-Fi 6
- 首次启动时，Windows 防火墙询问是否允许 Python 联网，请勾选 **专用网络** 并允许

## 安装

1. 下载本仓库（**Code → Download ZIP**，或 `git clone`），放到一个固定文件夹，例如 `C:\Apps\iPhoneMirror`。
2. 双击 **`install.bat`**。
3. 安装脚本会创建 Python 虚拟环境、安装依赖，并在桌面和开始菜单创建 **iPhone 投屏** 快捷方式。

如果以后移动了文件夹，请重新运行一次 `install.bat`，让快捷方式指向新位置。

## 使用

1. 双击桌面上的 **iPhone 投屏**。
2. iPhone 打开 **控制中心 → 屏幕镜像**，选择电脑名称（默认是电脑的计算机名）。
3. 连接成功后，窗口会显示 iPhone 画面。
4. 如果看不到电脑，确认 iPhone 和电脑在同一个 Wi-Fi、同一网段，并关闭 VPN、访客网络隔离或路由器的 AP 隔离。

## 窗口操作

- 鼠标移到窗口顶部：显示工具栏。
- 工具栏：**窗口置顶 / 最小化 / 关闭**。
- 拖动窗口：移动位置。
- 双击窗口：在常用大小之间切换。
- `Ctrl + 鼠标滚轮`：调整窗口大小。
- 右键菜单：
  - 窗口置顶
  - 声音开关
  - 窗口大小：小 / 中 / 大
  - 保存截图
  - 重命名电脑（修改 iPhone 屏幕镜像里显示的名称）
  - 打开日志
  - 退出

截图保存在 `图片\iPhone 投屏` 文件夹。

## 已知限制

- **AirPlay 镜像通常上限是 1080p / 60fps。** 把 `settings.json` 里的 `fps` 改成 120 只是向 iPhone 请求 120，iPhone 通常仍然只发 60；目前 Windows 上也没有成熟的开源 120fps iPhone 投屏方案。
- **Wi-Fi 抖动比帧率更影响观感。** 如果出现偶发卡顿，优先让电脑插网线、让 iPhone 靠近路由器，或把分辨率降到 720p，而不是继续提高 `fps`。
- **DRM 内容会黑屏。** Netflix、Apple TV 等受保护视频由 iPhone 端限制，接收端无法绕过。
- **不做键鼠控制。** 当前版本不会启动 USB 控制、WebDriverAgent 或相关辅助进程。
- **画面质量取决于网络。** 建议 5GHz / Wi-Fi 6；电脑能用网线时优先用网线。

## 设置

首次启动会生成 `%LOCALAPPDATA%\iPhoneMirror\settings.json`。常用项：

| 键 | 默认值 | 说明 |
|---|---|---|
| `name` | 计算机名 | iPhone 屏幕镜像里显示的名称 |
| `width`、`height` | `1920`、`1080` | 向 iPhone 请求的画面尺寸，`height` 决定清晰度 |
| `fps` | `60` | 向 iPhone 请求的帧率，不建议超过 60 |
| `audio` | `true` | 是否在电脑上播放 iPhone 声音 |
| `always_on_top` | `true` | 窗口是否置顶 |

文件里还会保存窗口位置和接收器身份信息（随机 MAC 地址和 Ed25519 密钥）。删除该文件可以重置全部设置，iPhone 会把它当成一个新的接收器。

## 工作原理

- 通过 mDNS 广播 `_airplay._tcp` 和 `_raop._tcp`，让 iPhone 在“屏幕镜像”里发现电脑。
- 通过 RTSP 处理 AirPlay 旧版配对、FairPlay 握手和会话建立。
- 视频为 H.264 / TCP，使用 AES-128-CTR 解密，由 PyAV（FFmpeg）解码。
- 音频为 AAC-ELD / RTP，使用 AES-CBC 解密，由 PyAV 解码并通过 sounddevice 播放。
- 窗口使用 PySide6（Qt）绘制。

## 开发与测试

在项目目录中运行：

```bat
rem FairPlay 已知答案测试
python tests/test_fairplay.py

rem 不连接 iPhone 的本地模拟测试
python -m iphone_mirror --local
rem 另开一个窗口，启动模拟 iPhone
python tools/fake_iphone.py 127.0.0.1 7100
```

`--local` 只监听 `127.0.0.1:7100`，不广播 mDNS，并使用单独的 `settings-local.json`，可以和正常实例同时运行。

旧版 USB 键鼠控制代码仍保留在仓库中，但当前版本不会启动。若要调试它，请额外安装 `requirements-control.txt`；发布投屏版时不需要这些依赖。

## 开源来源与许可

本项目是 [0xCodez/iphone-mirror-windows](https://github.com/0xCodez/iphone-mirror-windows) 的修改版，原项目使用 GPL-3.0。根据 GPL-3.0，本项目的修改版也必须继续使用 GPL-3.0 发布，不能改成 MIT 或闭源。

主要用到的开源项目：

- [UxPlay](https://github.com/FDH2/UxPlay)、[RPiPlay](https://github.com/FD-/RPiPlay)、[shairplay](https://github.com/juhovh/shairplay) 及 playfair：AirPlay / FairPlay 协议参考
- [PyAV](https://github.com/PyAV-Org/PyAV) / FFmpeg：音视频解码
- [PySide6](https://doc.qt.io/qtforpython-6/)：窗口界面
- [python-zeroconf](https://github.com/python-zeroconf/python-zeroconf)：mDNS 广播
- [cryptography](https://github.com/pyca/cryptography)：AES、Ed25519、X25519
- [numpy](https://numpy.org/)：帧数据转换
- [sounddevice](https://github.com/spatialaudio/python-sounddevice)：音频播放

完整依赖和许可证说明见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。`LICENSE` 是 GPL-3.0 官方英文原文，法律文本不翻译。

## 免责声明

本项目与 Apple Inc. 没有关联，也未获得 Apple 的认可或赞助。AirPlay、iPhone、FairPlay、iOS 是 Apple Inc. 的商标。AirPlay / FairPlay 属于 Apple 的私有协议，公开分发此类接收器实现存在法律灰区；请只用于你有权投屏的设备和内容，不要用于商业侵权用途。本项目不提供任何担保。
