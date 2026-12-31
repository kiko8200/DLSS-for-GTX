# DLSS for GTX

[English](README.md) | [简体中文](README_ZH.md)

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

pre-1 的《黑神话：悟空》用户日志确认两处补丁核验成功，用户短暂运行了内置性能测试；这不等同于完整稳定性、画质或性能验证。历史 [MX450 测试报告](docs/test-report/README.zh-CN.md) 属于此前环境，不能替代 v0.3.0 的运行验证。详见 [v0.3.0 验证记录](docs/VALIDATION-0.3.0.md)。

## 构建与许可

见 [BUILD.md](BUILD.md)。项目原创代码采用 [MIT](LICENSE)，内置 OptiPatcher 保留其 [MIT 许可](vendor/OptiPatcher/LICENSE)。为保持单 DLL 分发，两份完整许可分别嵌入 DLL 的 RCDATA 资源 101（OptiPatcher）和 102（项目）。历史 OptiScaler 源码保留原 GPL-3.0 许可，但不参与 v0.3.0 构建。详见 [许可范围](LICENSE-SCOPE.md)。
