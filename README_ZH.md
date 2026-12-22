# DLSS for GTX

[English](README.md) | [简体中文](README_ZH.md)

[![Release](https://img.shields.io/github/v/release/kiko8200/DLSS-for-GTX?label=release&logo=github&logoColor=white)](https://github.com/kiko8200/DLSS-for-GTX/releases)
[![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20Linux%20%28Wine%2FProton%29-blue?logo=linux&logoColor=white)](vendor/OptiScaler/setup_linux.sh)
[![API](https://img.shields.io/badge/API-DX11%20%7C%20DX12%20%7C%20Vulkan-blue)](vendor/OptiScaler/README.md#supported-upscalers)
[![NVIDIA DLSS](https://img.shields.io/badge/NVIDIA-DLSS-76B900?logo=nvidia&logoColor=white)](https://www.nvidia.com/en-us/geforce/technologies/dlss/)
[![OptiScaler](https://img.shields.io/badge/OptiScaler-0.9.5-green)](vendor/OptiScaler/README.md)


DLSS for GTX 是一个独立的社区项目，旨在让选定的 NVIDIA GTX GPU 能够使用 NVIDIA 官方 DLSS 超分辨率。OptiPatcher 通过针对游戏的补丁公开游戏内 DLSS 选项。选择 DLSS 后，实际执行的是游戏集成的 NVIDIA DLSS 实现。此配置包含 OptiScaler 0.9.5，主要用于加载 `OptiPatcher.asi`，并通过叠加层查看插件状态、确认 GPU 伪装已关闭。在此配置中，OptiScaler 不会替换游戏的 DLSS 实现。本项目与 NVIDIA 无关联。

## 下载与安装

1. 从本仓库的 GitHub Releases 下载 `DLSS-for-GTX-v0.2.0-windows-x64.zip`。
2. 将压缩包直接解压到游戏实际运行的 exe 文件所在目录，使 dxgi.dll 和 OptiScaler.ini 与该 exe 位于同一目录，并保留 `plugins` 目录结构。若目录中已有同名文件，请先备份。
Linux 的 Wine/Proton 环境需为本包配置 dxgi DLL 加载覆盖，可在 Steam 启动选项中填写 WINEDLLOVERRIDES="dxgi=n,b" %COMMAND%。

3. 启动游戏，在图形设置中选择 DLSS。按 `Insert` 打开 OptiScaler 叠加层。游戏标题旁出现 `(OP)` 表示 OptiPatcher 报告补丁已应用。`Spoof: OFF` 表示叠加层显示 GPU 伪装已关闭。

| 文件 | 用途 |
| --- | --- |
| `dxgi.dll` | OptiScaler 0.9.5，用于加载 ASI 插件并在叠加层显示状态 |
| `OptiScaler.ini` | 启用 ASI 插件加载，并在此配置中关闭帧生成和 GPU 伪装 |
| `plugins/OptiPatcher.asi` | 在受支持的游戏版本中应用专用补丁，公开游戏内 DLSS 选项 |

压缩包另包含 `Uninstall.bat`、`Uninstall.sh` 和各组件许可文件。

## 兼容性与测试

本项目以随包提供的 OptiScaler 0.9.5 为系统和图形 API 支持基础，包括 Windows、通过 Wine/Proton 运行的 Linux，以及 DirectX 11、DirectX 12 和 Vulkan。DLSS 的实际可用性还取决于游戏、适用的 OptiPatcher 补丁和 NVIDIA 驱动。上述 API 范围来自 OptiScaler 的能力说明，各游戏及 API 路径仍需使用本包分别验证。详见[上游 API 说明](vendor/OptiScaler/README.md#supported-upscalers)和 [Linux 安装脚本](vendor/OptiScaler/setup_linux.sh)。游戏兼容性取决于具体游戏版本，可查看 [OptiPatcher 游戏支持列表](https://github.com/optiscaler/OptiPatcher/blob/4acc9a65a67d71c36c54a738682b0fcab8b73340/GameSupport.md)。此版本旨在启用游戏内 DLSS 超分辨率选项，不包含帧生成和 DLSS 5。请勿在运行反作弊软件的游戏中使用。

目标硬件包括 NVIDIA GTX 10 系列和 16 系列、部分 MX 系列 GPU、CMP 30HX 和 P10X。兼容性需根据设备、驱动和游戏版本分别验证。

本项目的一项特殊案例测试在一台搭载 GeForce MX450 的联想笔记本上进行。该设备出现了异常的 NVIDIA 配置行为：NVIDIA App 中的 DLSS 模型选项可以修改，而通常该选项不可用。在《黑神话：悟空》中，DLSS 指示器在使用游戏内置设置时报告预设 F，使用 NVIDIA App 驱动覆盖时报告预设 E 和 K。本次测试中预设 K 明显降低帧率。这些观察仅适用于该笔记本和测试配置，未必代表其他 GPU。完整步骤、截图和结果请见 [MX450 特殊案例测试报告](docs/test-report/README.zh-CN.md)。

## 卸载

关闭游戏后，在游戏 exe 目录运行 Windows 卸载脚本 `Uninstall.bat`。Linux 用户在该目录运行 `sh ./Uninstall.sh`，并移除 `dxgi` 的 Wine/Proton 加载覆盖。脚本删除本包的运行文件、许可文件和卸载脚本，共用目录仅在为空时移除。若安装时替换了已有文件，请恢复备份。

从 v0.1.0 升级时，先移除旧包的 `version.dll`，再解压 v0.2.0。安装前请备份已有同名文件。

## 源码与许可

本项目自有打包和卸载脚本采用 [MIT 许可](LICENSE)。各组件许可范围详见 [LICENSE-SCOPE.md](LICENSE-SCOPE.md)。

[BUILD.md](BUILD.md) 记录了源码版本、依赖准备和打包步骤。OptiScaler 源码采用 [GPL-3.0](vendor/OptiScaler/LICENSE) 许可，OptiPatcher 采用 [MIT](vendor/OptiPatcher/LICENSE) 许可。上游源码中的第三方组件声明和许可证文件均予以保留。
