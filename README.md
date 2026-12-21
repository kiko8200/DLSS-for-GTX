# DLSS for GTX

DLSS for GTX 是面向 Windows 的社区兼容性项目。v0.1 将 OptiScaler 0.9.5、OptiPatcher 与预设配置组合为精简安装包，用于在部分搭载 NVIDIA GTX 或同代 GPU 的系统上测试游戏自带的 DLSS 超分辨率。项目与 NVIDIA 无关联。

## 下载与安装

1. 从本仓库的 GitHub Releases 下载 `DLSS-for-GTX-v0.1-windows-x64.zip`。
2. 将文件解压到游戏实际运行的 Windows x64 可执行文件所在目录，保留 `plugins` 目录结构。若已有同名文件，先备份。
3. 启动游戏并在图形设置中选择 DLSS。按 `Insert` 打开 OptiScaler 叠加层。标题旁的 `(OP)` 表示 OptiPatcher 已报告应用，`Spoof: OFF` 表示叠加层报告设备伪装关闭。

| 文件 | 用途 |
| --- | --- |
| `version.dll` | 以 Windows DLL 代理名加载的 OptiScaler 0.9.5 |
| `OptiScaler.ini` | 启用 ASI 插件加载并关闭帧生成及相关 GPU 伪装选项 |
| `plugins/OptiPatcher.asi` | 在支持的游戏版本中公开 DLSS 输入 |

## 兼容性

适用于 Windows 10/11。游戏适配取决于具体版本，可参考 [OptiPatcher 游戏适配表](https://github.com/optiscaler/OptiPatcher/blob/4acc9a65a67d71c36c54a738682b0fcab8b73340/GameSupport.md)。v0.1 的测试范围为超分辨率。帧生成和 DLSS 5 未纳入此版本。避免在启用了反作弊的游戏中使用。

GTX 10/16 系列、部分 MX 系列、CMP 30HX 和 P10X 是目标硬件范围，兼容性仍需按设备、驱动和游戏版本逐项验证。

项目作者在一台搭载 GeForce MX450 的联想笔记本上使用《黑神话：悟空》内置性能测试工具和 DLSS 指示器进行测试。游戏默认设置下显示预设 F，使用 NVIDIA App 进行驱动覆盖时分别显示预设 E 和 K。预设 K 在该测试环境下明显降低帧率。较新预设的可用性和性能可能因设备与驱动而异。

## 卸载

关闭游戏后，删除本次安装的三个文件。若安装时替换了原有同名文件，请恢复备份。

## 源码与许可

[构建与发布说明](BUILD.md)列出了源码提交、依赖获取方式和打包步骤。OptiScaler 采用 [GNU GPL v3](vendor/OptiScaler/LICENSE)，OptiPatcher 采用 [MIT](vendor/OptiPatcher/LICENSE)。第三方组件的许可及声明随上游源码保留。

