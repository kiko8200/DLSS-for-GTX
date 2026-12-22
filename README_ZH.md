# 中文说明

DLSS for GTX 是一个独立的社区项目，旨在让选定的 NVIDIA GTX GPU 能够使用 NVIDIA 官方 DLSS 超分辨率。OptiPatcher 通过针对游戏的补丁公开游戏内 DLSS 选项。选择 DLSS 后，实际执行的是游戏集成的 NVIDIA DLSS 实现。此配置包含 OptiScaler 0.9.5，主要用于加载 `OptiPatcher.asi`，并通过叠加层查看插件状态、确认 GPU 伪装已关闭。在此配置中，OptiScaler 不会替换游戏的 DLSS 实现。本项目与 NVIDIA 无关联。

## 下载与安装

1. 从本仓库的 GitHub Releases 下载 `DLSS-for-GTX-v0.1.0-windows-x64.zip`。
2. 将压缩包解压到包含游戏 Windows x64 可执行文件的目录，并保留 `plugins` 目录结构。若目录中已有同名文件，请先备份。
3. 启动游戏，在图形设置中选择 DLSS。按 `Insert` 打开 OptiScaler 叠加层。游戏标题旁出现 `(OP)` 表示 OptiPatcher 报告补丁已应用。`Spoof: OFF` 表示叠加层显示 GPU 伪装已关闭。

| 文件 | 用途 |
| --- | --- |
| `version.dll` | OptiScaler 0.9.5，用于加载 ASI 插件并在叠加层显示状态 |
| `OptiScaler.ini` | 启用 ASI 插件加载，并在此配置中关闭帧生成和 GPU 伪装 |
| `plugins/OptiPatcher.asi` | 在受支持的游戏版本中应用专用补丁，公开游戏内 DLSS 选项 |

## 兼容性与测试

面向 Windows 10 和 Windows 11。游戏兼容性取决于具体游戏版本，可查看 [OptiPatcher 游戏支持列表](https://github.com/optiscaler/OptiPatcher/blob/4acc9a65a67d71c36c54a738682b0fcab8b73340/GameSupport.md)。此版本旨在启用游戏内 DLSS 超分辨率选项，不包含帧生成和 DLSS 5。请勿在运行反作弊软件的游戏中使用。

目标硬件包括 NVIDIA GTX 10 系列和 16 系列、部分 MX 系列 GPU、CMP 30HX 和 P10X。兼容性需根据设备、驱动和游戏版本分别验证。

项目作者在一台搭载 GeForce MX450 的联想笔记本上，使用《黑神话：悟空》内置基准测试和 DLSS 指示器进行了测试。启用游戏内置 DLSS 后，默认设置下指示器显示预设 F。使用 NVIDIA App 驱动覆盖后，指示器显示预设 E 和 K。在该测试中，预设 K 明显降低帧率。预设是否可用及其性能表现可能因设备和驱动而异。

## 卸载

关闭游戏后，删除压缩包中的三个文件。如果安装时替换了已有文件，请恢复备份。

## 源码与许可

[BUILD.md](BUILD.md) 记录了源码版本、依赖准备和打包步骤。OptiScaler 源码采用 [GPL-3.0](vendor/OptiScaler/LICENSE) 许可，OptiPatcher 采用 [MIT](vendor/OptiPatcher/LICENSE) 许可。上游源码中的第三方组件声明和许可证文件均予以保留。

## 测试报告

查看 [MX450 测试报告](docs/test-report/README.zh-CN.md)，其中包含测试环境、步骤、指示器结果和截图。 [English test report](docs/test-report/README.md).
