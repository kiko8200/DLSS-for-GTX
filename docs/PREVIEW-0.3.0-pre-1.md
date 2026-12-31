# DLSS-for-GTX v0.3.0-pre-1 内部预览

此版本仅供内部测试，未发布。使用独立 x64 DXGI 代理，内置本地 vendor/OptiPatcher 的补丁逻辑。不需要 OptiScaler、OptiScaler.ini 或 plugins/OptiPatcher.asi，不提供 OptiScaler 叠加层与替代超分后端。

关闭游戏，先备份并移走旧版由本项目安装的代理 DLL、OptiScaler.ini 和 OptiPatcher.asi，避免重复加载。将本预览的 dxgi.dll 和 dfg-log.ini 放入游戏实际 x64 可执行文件目录。不要覆盖其他工具的同名代理。保留游戏原有 DLSS 文件。本预览不修改磁盘上的游戏 EXE。

在 dfg-log.ini 中设置：

```ini
[Log]
Enabled=1
```

Enabled=1 会向 DLL 同目录的 dfg.log 追加日志；Enabled=0 或缺少配置时不写日志。修改后重启游戏。日志目录必须可写，日志失败不会阻止补丁。禁用日志不会删除旧日志，确认时间戳和 pid 后再判断新会话。

- SESSION_START / DLL_LOADED：代理已执行初始化（首次调用 DXGI 导出时）。
- DXGI_FORWARDING_READY：系统 DXGI 导出已解析。
- PATCH_WRITE_VERIFIED：补丁字节已写入并核验，同时成功恢复页保护和刷新指令缓存。
- UNLOCK_PATCH_APPLIED：上游报告成功、至少一处写入成功且无写入失败。
- NO_PATCH_APPLIED：当前没有应用补丁，可能不在适配范围或游戏版本特征码不匹配。
- PATCH_PARTIAL_OR_UNCONFIRMED / PATCH_FAILED_OR_PARTIAL：不能确认完整解锁，查看写入记录。
- DLSS_RUNTIME=UNCONFIRMED：此预览没有监测 NGX 特性创建和帧执行；补丁成功不证明实际 DLSS 渲染成功。需要在游戏中确认 DLSS 选项并配合运行指示器或后续运行日志验证。

当前保留本地 OptiPatcher 的游戏适配逻辑，包含其相关 Streamline 检查，并不新增硬件 DLSS 能力。未验证每款游戏或每款显卡的运行兼容性。初始化在首次 DXGI 调用时同步执行，过早执行硬件检测或延迟加载 UnityPlayer.dll 的游戏可能无法应用补丁。避免用于反作弊环境。

构建：在源码仓库运行 `./Build-Preview.ps1`，需要 VS 2022 x64 C++ Build Tools 与 Windows SDK。仅编译本地 OptiPatcher 及 src/standalone，不编译或链接 OptiScaler。生成到仓库外 ../previews/0.3.0-pre-1/。转发表按构建机器系统 DXGI 导出生成；仅承诺当前测试系统，其他 Windows 版本需额外验证。构建副本修正上游扫描器的一字节越界读取，vendor 源码保持原样。

卸载：关闭游戏后移走本预览 dxgi.dll、dfg-log.ini 和 dfg.log，恢复备份。随包保留 OptiPatcher MIT 许可。
