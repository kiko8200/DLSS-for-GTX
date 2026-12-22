# DLSS for GTX

An independent community compatibility project intended to enable in-game DLSS super resolution on selected NVIDIA GTX GPUs. Version 0.1.0 packages OptiScaler 0.9.5, OptiPatcher, and a project-specific configuration for testing. This project is not affiliated with NVIDIA.

## Download and install

1. Download `DLSS-for-GTX-v0.1.0-windows-x64.zip` from this repository's GitHub Releases.
2. Extract the archive into the game directory containing the Windows x64 game executable. Preserve the `plugins` folder structure. Back up any files with matching names before installation.
3. Launch the game and select DLSS in its graphics settings. Press `Insert` to open the OptiScaler overlay. `(OP)` beside the game title indicates that OptiPatcher reports its patch was applied. `Spoof: OFF` indicates that the overlay reports GPU spoofing is disabled.

| File | Purpose |
| --- | --- |
| `version.dll` | OptiScaler 0.9.5 loaded under a Windows DLL proxy name |
| `OptiScaler.ini` | Project configuration that enables ASI plugin loading and disables frame generation and related GPU spoofing options |
| `plugins/OptiPatcher.asi` | Exposes DLSS inputs in supported game versions |

## Compatibility and testing

Designed for Windows 10 and 11. Game compatibility depends on the specific game version. See the [OptiPatcher game support list](https://github.com/optiscaler/OptiPatcher/blob/4acc9a65a67d71c36c54a738682b0fcab8b73340/GameSupport.md). Version 0.1 focuses on super resolution. Frame generation and DLSS 5 are outside this release's scope. Do not use this project with games running anti-cheat software.

Target hardware includes NVIDIA GTX 10 and 16 series, selected MX series GPUs, CMP 30HX, and P10X. Compatibility should be verified for each device, driver, and game version.

The project author tested on a Lenovo laptop with a GeForce MX450 using the built-in benchmark in *Black Myth: Wukong* and a DLSS indicator. The game showed preset F with default settings. With NVIDIA App driver overrides, the indicator showed presets E and K. Preset K significantly reduced frame rate in that test. Preset availability and performance may vary by device and driver.

## Uninstall

Close the game and remove the three files included in the package. Restore any backups if installation replaced files that were already present.

## Source and licenses

See [BUILD.md](BUILD.md) for source revisions, dependency setup, and packaging instructions. The included OptiScaler source is licensed under [GPL-3.0](vendor/OptiScaler/LICENSE). OptiPatcher is licensed under [MIT](vendor/OptiPatcher/LICENSE). Third-party component notices and license files are preserved with the upstream source.

---

<a id="简体中文"></a>
# 中文说明

[English](#english) | [简体中文](#简体中文)

DLSS for GTX 是一个独立的社区兼容性项目，旨在让选定的 NVIDIA GTX GPU 支持游戏内 DLSS 超分辨率功能。v0.1.0 将 OptiScaler 0.9.5、OptiPatcher 和项目配置打包，用于兼容性测试。本项目与 NVIDIA 无关联。

## 下载与安装

1. 从本仓库的 GitHub Releases 下载 `DLSS-for-GTX-v0.1-windows-x64.zip`。
2. 将压缩包解压到包含游戏 Windows x64 可执行文件的目录，并保留 `plugins` 目录结构。若目录中已有同名文件，请先备份。
3. 启动游戏，在图形设置中选择 DLSS。按 `Insert` 打开 OptiScaler 叠加层。游戏标题旁出现 `(OP)` 表示 OptiPatcher 报告补丁已应用。`Spoof: OFF` 表示叠加层显示 GPU 伪装已关闭。

| 文件 | 用途 |
| --- | --- |
| `version.dll` | 以 Windows DLL 代理名称加载的 OptiScaler 0.9.5 |
| `OptiScaler.ini` | 项目配置，启用 ASI 插件加载并关闭帧生成及相关 GPU 伪装选项 |
| `plugins/OptiPatcher.asi` | 在受支持的游戏版本中公开 DLSS 输入 |

## 兼容性与测试

面向 Windows 10 和 Windows 11。游戏兼容性取决于具体游戏版本，可查看 [OptiPatcher 游戏支持列表](https://github.com/optiscaler/OptiPatcher/blob/4acc9a65a67d71c36c54a738682b0fcab8b73340/GameSupport.md)。v0.1 侧重超分辨率，不包含帧生成和 DLSS 5。请勿在运行反作弊软件的游戏中使用。

目标硬件包括 NVIDIA GTX 10 系列和 16 系列、部分 MX 系列 GPU、CMP 30HX 和 P10X。兼容性需根据设备、驱动和游戏版本分别验证。

项目作者在一台搭载 GeForce MX450 的联想笔记本上，使用《黑神话：悟空》内置基准测试和 DLSS 指示器进行了测试。默认设置下游戏显示预设 F。使用 NVIDIA App 驱动覆盖后，指示器显示预设 E 和 K。在该测试中，预设 K 明显降低帧率。预设是否可用及其性能表现可能因设备和驱动而异。

## 卸载

关闭游戏后，删除压缩包中的三个文件。如果安装时替换了已有文件，请恢复备份。

## 源码与许可

[BUILD.md](BUILD.md) 记录了源码版本、依赖准备和打包步骤。OptiScaler 源码采用 [GPL-3.0](vendor/OptiScaler/LICENSE) 许可，OptiPatcher 采用 [MIT](vendor/OptiPatcher/LICENSE) 许可。上游源码中的第三方组件声明和许可证文件均予以保留。