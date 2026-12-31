# DLSS for GTX

[简体中文](README.md) | [English](README_EN.md)

[![Release](https://img.shields.io/github/v/release/kiko8200/DLSS-for-GTX?label=release&logo=github&logoColor=white)](https://github.com/kiko8200/DLSS-for-GTX/releases)
[![Platform](https://img.shields.io/badge/platform-Windows%20x64-0078D4?logo=windows&logoColor=white)](docs/VALIDATION-0.3.0.md)
[![API](https://img.shields.io/badge/API-DirectX%2011%20%7C%2012-blue)](docs/VALIDATION-0.3.0.md)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![NVIDIA DLSS](https://img.shields.io/badge/NVIDIA-DLSS-76B900?logo=nvidia&logoColor=white)](https://www.nvidia.com/en-us/geforce/technologies/dlss/)

DLSS for GTX 是独立的社区兼容性项目，面向部分 NVIDIA GTX 及同代 GPU，使用 OptiPatcher 的游戏专用补丁公开游戏自带的 DLSS 选项。实际兼容性取决于显卡、驱动和游戏版本。本项目与 NVIDIA 无关联。

## 兼容性与测试

当前独立代理面向 Windows x64。此前 OptiScaler 的 Vulkan、Linux/Wine/Proton 支持范围不代表此独立版本已验证兼容。DXGI 导出按构建系统生成，其他 Windows 版本需要验证。游戏与硬件适配仍需逐项测试；本项目不会凭空增加硬件能力，也不提供替代超分后端。避免在启用反作弊的游戏中使用。

### 目标显卡范围

| 显卡 | 当前证据 |
| --- | --- |
| GeForce MX450 | 旧版 OptiScaler 方案的《赛博朋克 2077》测试报告有截图记录；尚无 v0.3.0 独立 DLL 的实机基准测试 |
| GTX 10 系列 | 目标范围，尚需按型号、驱动和游戏版本验证 |
| GTX 16 系列 | 目标范围，尚需按型号、驱动和游戏版本验证 |
| 其他 MX 系列 | 目标范围，尚需按型号、驱动和游戏版本验证 |
| CMP 30HX | 目标范围，尚需按型号、驱动和游戏版本验证 |
| P10X 系列 | 目标范围，尚需按型号、驱动和游戏版本验证 |

此表沿用项目早期列出的目标显卡系列。列入目标范围不表示已通过 v0.3.0 验证；游戏能否显示 DLSS 选项，还取决于 OptiPatcher 对游戏版本的适配。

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
