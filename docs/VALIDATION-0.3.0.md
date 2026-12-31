# v0.3.0 验证记录

本地 Windows x64 构建和自动测试通过：

- 三个 DXGI 工厂接口均成功返回可释放的 COM 对象。
- 合成的 Wukong 特征码样本写入并核验成功，PatchResult=true。
- 不支持的进程得到 NO_PATCH_APPLIED 和 PatchResult=false。
- 不提供 INI 时自动生成 dfg.log；保留旧 Enabled=0 INI 也会正常记录日志。
- 每种测试均连续启动两次；每个进程仅记录一次初始化，第二次向同一日志追加。
- 日志包含 version=0.3.0，不包含 DLSS_RUNTIME 固定提示。
- DLL 内的两个 RCDATA 许可资源均存在并包含 MIT 授权文本。
- DLL 依赖检查仅列出 KERNEL32.dll，没有链接 OptiScaler。
- ZIP 仅含 dxgi.dll，解压内容与构建产物 SHA-256 一致。
- 文件版本 0.3.0，产品版本 0.3.0，不带预览标记。

SHA-256：5F36B52A3468367909826402CAF3BFC2252E416964B3A71AB1279581D9C271BF

用户提供的 pre-1 真实《黑神话：悟空》日志确认两处补丁成功，用户短暂运行了游戏内置性能测试。v0.3.0 本次未重新进行真实游戏测试；自动测试使用合成特征码，不证明实际 DLSS 特性创建、帧执行、性能、画质或长时间稳定性。其他 Windows 版本、其余 DXGI 导出与非 DXGI 游戏加载路径未经全面测试。

构建与打包脚本不自动创建 GitHub Release。
