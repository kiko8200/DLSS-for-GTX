# v0.3.0

- 使用单个 dxgi.dll，内置 OptiPatcher，不再依赖 OptiScaler 或外置 ASI。
- 默认在游戏运行首次调用 DXGI 时生成或追加 dfg.log，无需 INI 配置。
- 移除固定的 DLSS_RUNTIME=UNCONFIRMED 提示，保留加载、系统转发、补丁写入和汇总状态。
- 本次运行的新日志确认组件已加载；UNLOCK_PATCH_APPLIED 确认解锁补丁已应用，加载成功不代表实际 DLSS 渲染已验证。
- 卸载时关闭游戏并删除 dxgi.dll 与 dfg.log，必要时恢复原 DLL 备份。
- 分发包仅含 dxgi.dll，项目与 OptiPatcher 许可嵌入 DLL。

从旧版升级请先移走旧版由本项目安装的代理、OptiScaler.ini、OptiPatcher.asi 和 dfg-log.ini。详见中英文 README。
