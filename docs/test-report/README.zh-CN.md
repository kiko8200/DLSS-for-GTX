# DLSS for GTX 测试报告

[English](README.md) | [简体中文](README.zh-CN.md)

## 测试环境

- **设备：** 一台搭载 NVIDIA GeForce MX450 的联想笔记本电脑。
- **游戏：**《黑神话：悟空》。
- **验证工具：** DLSS 指示器。
- **测试目的：** 观察使用游戏内置 DLSS 以及 NVIDIA App 驱动覆盖时，指示器报告的 DLSS 超分辨率预设。

作者观察到，NVIDIA 似乎遗漏了一项配置，导致了功能异常。在这台 MX450 设备上，可以通过 NVIDIA App 修改 DLSS 超分辨率模型，而通常该选项是灰色且无法修改的。其他 GTX GPU 可能可以使用 NVIDIA Profile Inspector（NVPI）修改该模型。

原报告指出，通过 OptiScaler 或 HelixSR 等 hook 运行 DLSS 超分辨率时，即使游戏仍在运行其内置 DLSS 模型（例如 HelixSR 的情况），DLSS 指示器也不会显示检测到的预设。在本次测试中，只有在游戏内置 DLSS 运行，并且在适用时启用了 NVIDIA App 驱动覆盖的情况下，指示器才显示预设。

## 测试一：NVIDIA App 使用 3D 应用程序设置

1. 在 NVIDIA App 中将 DLSS 超分辨率模型设为**使用 3D 应用程序设置**，然后启动游戏。
2. 按 `Insert`，确认 OptiScaler 叠加层显示 **Spoof: NO**。
3. 在游戏中启用 DLSS，并运行游戏自带的基准测试。
4. DLSS 指示器检测到预设 **F**。

![NVIDIA App 使用 3D 应用程序设置，指示器显示预设 F](image1.png)

## 测试二：NVIDIA App 驱动覆盖设为预设 E

1. 在 NVIDIA App 中将 DLSS 超分辨率模型设为**预设 E**，然后启动游戏。
2. 按 `Insert`，确认 OptiScaler 叠加层显示 **Spoof: NO**。
3. 确认驱动覆盖处于启用状态。
4. 在游戏中启用 DLSS，并运行游戏自带的基准测试。
5. DLSS 指示器检测到预设 **E**，并显示当前处于驱动覆盖状态。

## 测试三：NVIDIA App 驱动覆盖设为预设 K

1. 在 NVIDIA App 中将 DLSS 超分辨率模型设为**预设 K**，然后启动游戏。
2. 按 `Insert`，确认 OptiScaler 叠加层显示 **Spoof: NO**。
3. 确认驱动覆盖处于启用状态。
4. 在游戏中启用 DLSS，并运行游戏自带的基准测试。
5. DLSS 指示器检测到预设 **K**，并显示当前处于驱动覆盖状态。

**观察结果：** 本次测试中使用预设 K 时帧率大幅下降。作者不建议在此配置下使用该预设。

![NVIDIA App DLSS 模型设置界面显示预设 K](image2.png)

![DLSS 指示器已启用，帧生成指示器已禁用](image3.png)

## 结论

根据本次测试，在公开游戏内 DLSS 选项后，可以像使用游戏正常提供的 DLSS 选项一样使用 DLSS，也包括 NVIDIA App 驱动覆盖功能。

*那么，NVIDIA 呢？*
