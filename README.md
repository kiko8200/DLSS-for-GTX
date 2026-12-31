# DLSS for GTX

[简体中文](README.md) | [English](README_EN.md)

[![Release](https://img.shields.io/github/v/release/kiko8200/DLSS-for-GTX?label=release&logo=github&logoColor=white)](https://github.com/kiko8200/DLSS-for-GTX/releases)
[![Platform](https://img.shields.io/badge/platform-Windows%20x64-0078D4?logo=windows&logoColor=white)](docs/VALIDATION-0.3.0.md)
[![API](https://img.shields.io/badge/API-DirectX%2011%20%7C%2012-blue)](docs/VALIDATION-0.3.0.md)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![NVIDIA DLSS](https://img.shields.io/badge/NVIDIA-DLSS-76B900?logo=nvidia&logoColor=white)](https://www.nvidia.com/en-us/geforce/technologies/dlss/)

DLSS for GTX 是独立的社区兼容性项目，面向部分 NVIDIA GTX 及同代 GPU，使用 OptiPatcher 的游戏专用补丁公开游戏自带的 DLSS 选项。实际兼容性取决于显卡、驱动和游戏版本。本项目与 NVIDIA 无关联。

## v0.3.0 安装

v0.3.0 开始使用单个 `dxgi.dll`，内置 OptiPatcher，不再需要 OptiScaler、外置 ASI、INI 配置或叠加层。Release 压缩包仅包含 `dxgi.dll`。

1. 从本仓库 [Releases](https://github.com/kiko8200/DLSS-for-GTX/releases) 下载 v0.3.0 的 `dxgi.dll` 或 `DLSS-for-GTX-v0.3.0-windows-x64.zip`（若已发布）。
2. 关闭游戏，将 `dxgi.dll` 放入游戏实际运行的 Windows x64 EXE 所在目录。已有同名文件时先备份，不要覆盖其他工具的代理。
3. 启动游戏。从 v0.3.0 开始，首次调用 DXGI 时会默认在 DLL 同目录生成 `dfg.log`；本次运行生成的新日志或新增的 `SESSION_START` / `DLL_LOADED` 记录表示本组件已加载。目录需要有写入权限。
4. 查看 `PATCH_SUMMARY`：`UNLOCK_PATCH_APPLIED` 表示解锁补丁成功应用；`NO_PATCH_APPLIED` 表示未应用补丁，可能不支持此游戏或当前游戏版本。加载成功与补丁成功是两个不同的状态。随后在游戏设置中选择 DLSS。

日志默认开启，无 INI 开关。记录初始化、DXGI 转发和补丁写入结果，不定时记录游戏过程，也不检测 DLSS 实际帧执行。每次启动向同一日志追加记录，通常不到 1 KB，长期多次启动仍会累积；可在关闭游戏后删除日志，下次运行会重新生成。旧日志的存在不能证明当前运行加载成功，请确认时间或新会话记录。

## 升级与卸载

从 v0.1/v0.2 或 pre-1 升级前，关闭游戏，备份并移走旧版由本项目安装的 `version.dll` 或 `dxgi.dll`、`OptiScaler.ini`、`plugins/OptiPatcher.asi` 和 `dfg-log.ini`；不要删除其他工具的文件。v0.3.0 不再读取 `dfg-log.ini`。

卸载 v0.3.0：关闭游戏，删除本次安装的 `dxgi.dll` 和运行生成的 `dfg.log` 即可。如果安装时替换了原有同名 DLL，请恢复备份。

## 兼容性与测试

当前独立代理面向 Windows x64。此前 OptiScaler 的 Vulkan、Linux/Wine/Proton 支持范围不代表此独立版本已验证兼容。DXGI 导出按构建系统生成，其他 Windows 版本需要验证。游戏与硬件适配仍需逐项测试；本项目不会凭空增加硬件能力，也不提供替代超分后端。避免在启用反作弊的游戏中使用。

pre-1 的《黑神话：悟空》用户日志确认两处补丁核验成功，用户短暂运行了内置性能测试；这不等同于完整稳定性、画质或性能验证。详见 [v0.3.0 验证记录](docs/VALIDATION-0.3.0.md)。

## MX450 实测：《赛博朋克 2077》

以下数据来自新版测试报告的游戏内置基准测试截图：联想 Yoga 14sIHU 2021、MX450 2 GB、i5-11300H、16 GB 内存、Windows 10、驱动 621.01，游戏版本 2.51。输出为 1920 × 1080 窗口模式，纹理低，关闭帧生成、光线追踪和光线重构。

| 模型选择方式 | 指示器预设 | DLSS 画质档 | 平均 FPS | 最低 FPS | 最高 FPS | 结果截图 |
| --- | --- | --- | ---: | ---: | ---: | --- |
| 游戏设置：卷积神经网络 | E | 自动 | 10.07 | 8.37 | 11.79 | [原图](docs/test-report/cyberpunk2077/image9.png) |
| NVIDIA App 驱动覆盖 | F | 超级性能 | 11.70 | 10.03 | 13.95 | [原图](docs/test-report/cyberpunk2077/image12.png) |
| 游戏设置：Transformer Gen 1 | J | 超级性能 | 4.26 | 3.99 | 4.51 | [原图](docs/test-report/cyberpunk2077/image14.png) |
| NVIDIA App 驱动覆盖 | K | 超级性能 | 4.22 | 3.98 | 4.48 | [原图](docs/test-report/cyberpunk2077/image17.png) |

每组为一份基准测试结果，最低 FPS 并非 1% Low。E 使用“自动”，其余使用“超级性能”，不能将 E 与 F 的差异全部归因于预设；没有原生或 FSR 帧率对照，不据此计算 DLSS 性能提升。截图使用 OptiScaler 0.9.5 查看状态，未标明项目包版本，因此不作为 v0.3.0 独立 DLL 的直接性能测试。J、K 在该配置下约为 4.2 FPS，作者不建议使用。设置、指示器及原始结果见[完整中文测试报告](docs/test-report/README.md)。

## 构建与许可

见 [BUILD.md](BUILD.md)。项目原创代码采用 [MIT](LICENSE)，内置 OptiPatcher 保留其 [MIT 许可](vendor/OptiPatcher/LICENSE)。为保持单 DLL 分发，两份完整许可分别嵌入 DLL 的 RCDATA 资源 101（OptiPatcher）和 102（项目）。历史版本使用过 OptiScaler；其源码及 GPL-3.0 许可见[上游 v0.9.5](https://github.com/optiscaler/OptiScaler/tree/90d9568d576d93ebb2d6c1c207596d21e9900651)。v0.3.0 不编译或链接 OptiScaler。详见 [许可范围](LICENSE-SCOPE.md)。
