# 构建 v0.3.0

需要 Visual Studio 2022 Build Tools 的 x64 C++ 工具、Windows SDK 和 PowerShell。

```powershell
./Build.ps1
./Test.ps1
./Package.ps1
```

Build.ps1 仅编译 src/standalone 和 vendor/OptiPatcher/OptiPatcher 中的本地源码，不构建 OptiScaler，也不下载依赖。输出 .build/runtime-0.3.0/dxgi.dll，文件版本为 0.3.0。补丁表直接包含本地 OptiPatcher dllmain.cpp；用新的写入器核验补丁字节、页保护恢复和指令缓存刷新。上游扫描器的一字节越界读取修正仅作用于生成的构建副本。

DXGI 转发表按构建机器的系统 DLL 生成，保留名称和对应 ordinal。MASM 跳板保存寄存器参数，在首次调用时完成初始化，然后转发到系统 DXGI。其他 Windows 版本和非 DXGI 加载路径需单独验证。

默认追加写入 DLL 同目录的 dfg.log，不读取 INI，不输出固定的 DLSS_RUNTIME 提示。无目录写权限时可能无法生成日志，但不会因此禁止补丁。

Test.ps1 检查三个 DXGI 工厂接口、合成样本补丁、不匹配路径、无 INI 自动日志、旧 Enabled=0 INI 被忽略、两次进程启动追加日志、每个进程仅初始化一次，以及两份嵌入许可。它不验证真实游戏的 DLSS 渲染。

Package.ps1 默认生成仓库外 ../releases/0.3.0/DLSS-for-GTX-v0.3.0-windows-x64.zip，压缩包仅包含 dxgi.dll。已有同名 ZIP 时会拒绝覆盖。项目和 OptiPatcher 的完整 MIT 许可嵌入 RCDATA 102 和 101，无需额外文件。可将该 DLL 单独作为 Release 资产上传。

这些脚本不会创建 Git 标签或 GitHub Release，也不会推送 Git。历史 v0.2.0 使用 OptiScaler 的构建和包结构不适用于 v0.3.0。
