# 构建与发布

## 源码对应关系

| 发布文件 | 文件版本资源 | 源码快照 |
| --- | --- | --- |
| `dxgi.dll` | OptiScaler.dll，0.9.5.5，0.9.5-final (90d9568) | [OptiScaler 90d9568](https://github.com/optiscaler/OptiScaler/tree/90d9568d576d93ebb2d6c1c207596d21e9900651)，位于 `vendor/OptiScaler` |
| `plugins/OptiPatcher.asi` | 4acc9a6 | [OptiPatcher 4acc9a6](https://github.com/optiscaler/OptiPatcher/tree/4acc9a65a67d71c36c54a738682b0fcab8b73340)，位于 `vendor/OptiPatcher` |

提交号由原始源码 ZIP 的归档注释与发布文件的 Windows 版本资源交叉核对。重新构建的文件可能携带不同的构建时间和签名信息。

## 从固定提交构建

使用 Visual Studio 2022 Developer PowerShell。需安装 MSVC v143 C++ 工具集、Windows SDK、MSBuild 和 Git。下列命令在仓库根目录执行。OptiScaler 的七个 Git 子模块通过固定提交的 Git 记录恢复。

```powershell
git clone https://github.com/optiscaler/OptiScaler.git .build/OptiScaler
git -C .build/OptiScaler checkout --detach 90d9568d576d93ebb2d6c1c207596d21e9900651
git -C .build/OptiScaler submodule update --init --recursive

git clone https://github.com/optiscaler/OptiPatcher.git .build/OptiPatcher
git -C .build/OptiPatcher checkout --detach 4acc9a65a67d71c36c54a738682b0fcab8b73340

msbuild .build/OptiScaler/OptiScaler.sln /m /p:Configuration=Release /p:Platform=x64 /p:PostBuildEventUseInBuild=false
msbuild .build/OptiPatcher/OptiPatcher.sln /m /p:Configuration=Release /p:Platform=x64
```

两项构建成功后，将各自 `x64/Release` 下的 `OptiScaler.dll` 和 `OptiPatcher.asi` 传给打包脚本。脚本把前者以 `dxgi.dll` 名称放入 ZIP，并使用本仓库的 `config/OptiScaler.ini`。

```powershell
.\Package.ps1 -OptiScalerDll .build/OptiScaler/x64/Release/OptiScaler.dll -OptiPatcherAsi .build/OptiPatcher/x64/Release/OptiPatcher.asi
```

## 发布 v0.2.0

[GitHub Releases](https://github.com/kiko8200/DLSS-for-GTX/releases) 提供预编译包，源码仓库不包含发布 ZIP。打包脚本默认将 `DLSS-for-GTX-v0.2.0-windows-x64.zip` 输出到源码仓库旁的 `../releases/0.2.0/`（当前工作区为 `DLSS-for-GTX/releases/0.2.0/`），创建 GitHub Release 时上传该 ZIP。压缩包内的 `licenses` 目录带有上游许可及源码出处。

归档中的运行文件 SHA-256：

| 文件 | SHA-256 |
| --- | --- |
| `dxgi.dll` | `e2300905b2b7e6e14c8c4b02c0c555c4582fafc92a2e36e117ce027b7e259d59` |
| `plugins/OptiPatcher.asi` | `c8fc02b5d0a43cb1c7701d207127b8d303d802b8a3e0c0b4e8e12158233dbd90` |
| `OptiScaler.ini` | `904e50dd120d466b057befd3e3eb8bf94ba9966ffee2bc94251072a87be05797` |

