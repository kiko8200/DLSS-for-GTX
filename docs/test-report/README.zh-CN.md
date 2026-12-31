# DLSS for GTX 测试报告

[简体中文](README.md) | [English](README.en.md)

本报告根据项目目录中新版《测试报告.docx》的文字与原始截图整理，测试对象为《赛博朋克 2077》2.51。四组测试中，DLSS 指示器分别显示预设 E、F、J、K。

截图使用 OptiScaler 0.9.5-final（90d9568）查看状态，叠加层报告 `Spoof: Off`。本报告未标明所用 DLSS-for-GTX 包版本，因此这些数据属于截图中的测试环境，不能直接视为 v0.3.0 单 DLL 版本的性能实测；v0.3.0 的安装与日志说明见[项目主页](../../README.md)。

## 测试环境

| 项目 | 记录 |
| --- | --- |
| 设备 | 联想 Yoga 14sIHU 2021 笔记本 |
| CPU | Intel Core i5-11300H @ 3.10 GHz |
| GPU | NVIDIA GeForce MX450，标称 2 GB；基准测试报告 1906 MB |
| 内存 | 16 GB（基准测试报告 16384 MB） |
| 系统 | Windows 10 专业版，10.0.19045 |
| NVIDIA 驱动 | 621.01（基准测试显示 62101 [r620_97]） |
| 游戏 | 《赛博朋克 2077》2.51 |
| 图形 API | D3D12（叠加层与指示器记录） |
| 输出设置 | 1920 × 1080，窗口模式，纹理质量低，画面预设为自定义 |
| 关闭的选项 | 垂直同步、帧率上限、帧生成、光线追踪、DLSS 光线重构 |
| DLSS 锐化 | 0.50 |
| 验证方式 | 游戏内置基准测试、DLSS 指示器、OptiScaler 状态叠加层 |

![DLSS 指示器：超分辨率指示器开启，帧生成指示器关闭](cyberpunk2077/image1.png)

<details>
<summary>设备与驱动截图</summary>

![设备系统信息，保留原报告中的遮挡](cyberpunk2077/image2.jpeg)

![NVIDIA App 驱动版本 621.01](cyberpunk2077/image3.png)

</details>

## 测试目的与前置观察

测试用于观察在该 MX450 上公开游戏 DLSS 选项后，游戏内模型选择与 NVIDIA App 驱动覆盖能否反映到 DLSS 指示器，并记录对应基准测试帧率。

作者在这台设备上可以通过 NVIDIA App 修改 DLSS 模型预设，认为这是异常开放的配置。原报告还提出其他 GTX GPU 可能通过 NVIDIA Profile Inspector 修改模型，但未提供其他设备的测试，故不作为本报告已验证的结论。

原报告展示了未解锁时的游戏设置和解锁后的 DLSS 选项。作者对 OptiScaler、HelixSR 等加载方式下指示器行为的描述，仅代表其测试观察，不能推广为所有版本或配置的通用规则；本报告中的截图同时展示了 OptiScaler 叠加层和 DLSS 指示器。

<details>
<summary>驱动默认设置与解锁前后截图</summary>

![NVIDIA App：使用 3D 应用程序设置](cyberpunk2077/image4.png)

![原报告的未解锁设置画面：显示 FSR 2.1](cyberpunk2077/image5.png)

![解锁后的 DLSS 设置画面](cyberpunk2077/image6.png)

</details>

## 帧率结果

以下数值直接抄录游戏基准测试结果页，单位为 FPS；“最低 FPS”不是 1% Low。每组仅提供一张结果截图，不表示多次运行的统计平均值。

| 测试 | NVIDIA App 模型设置 | 游戏模型（结果页） | 指示器预设 | DLSS 画质档 | 平均 FPS | 最低 FPS | 最高 FPS | 用时（秒） | 帧数 | 结果截图 |
| --- | --- | --- | --- | --- | ---: | ---: | ---: | ---: | ---: | --- |
| 一 | 使用 3D 应用程序设置 | 卷积神经网络 | E | 自动 | 10.07 | 8.37 | 11.79 | 96.84 | 975 | [原图](cyberpunk2077/image9.png) |
| 二 | 驱动覆盖 F | 卷积神经网络 | F | 超级性能 | 11.70 | 10.03 | 13.95 | 83.56 | 978 | [原图](cyberpunk2077/image12.png) |
| 三 | 使用 3D 应用程序设置 | Transformer 模型 Gen 1 | J | 超级性能 | 4.26 | 3.99 | 4.51 | 228.09 | 972 | [原图](cyberpunk2077/image14.png) |
| 四 | 驱动覆盖 K | 卷积神经网络（游戏页面显示） | K | 超级性能 | 4.22 | 3.98 | 4.48 | 230.73 | 974 | [原图](cyberpunk2077/image17.png) |

**比较时需要保留设置差异：** E 为“自动”，F、J、K 为“超级性能”。E 指示器截图显示 1280 × 720 → 1920 × 1080，其余三组指示器截图显示 640 × 360 → 1920 × 1080；这些是截图瞬间的记录，不保证整段基准测试始终采用同一内部分辨率。因此不能把 E 与 F 的帧率差异全部归因于预设。原报告没有原生分辨率、关闭 DLSS 或 FSR 的帧率对照，无法据此计算 DLSS 相对这些模式的性能提升。

## 测试一：使用游戏设置，指示器显示 E

NVIDIA App 选择“使用 3D 应用程序设置”，游戏结果页模型为“卷积神经网络”，DLSS 画质为“自动”。作者按 Insert 查看旧测试环境的 OptiScaler 叠加层，确认显示 `Spoof: Off`，再运行基准测试。指示器显示 `Render Preset: E` 和 `default`。

![测试一状态：Spoof Off，指示器显示 E](cyberpunk2077/image7.png)

![测试一指示器：E、default、1280 × 720 输入](cyberpunk2077/image8.png)

![测试一结果：平均 10.07 FPS](cyberpunk2077/image9.png)

## 测试二：驱动覆盖 F

NVIDIA App 选择预设 F。指示器显示 `Render Preset: F` 和 `nvapp_override`，叠加层也提示预设由外部覆盖。结果页仍显示游戏设置的“卷积神经网络”，DLSS 画质为“超级性能”。

![NVIDIA App 选择 F](cyberpunk2077/image10.png)

![测试二指示器：F、nvapp_override](cyberpunk2077/image11.png)

![测试二结果：平均 11.70 FPS](cyberpunk2077/image12.png)

## 测试三：游戏选择 Transformer 模型 Gen 1，指示器显示 J

NVIDIA App 使用 3D 应用程序设置，游戏切换为 Transformer 模型 Gen 1，DLSS 画质为“超级性能”。指示器显示 `Render Preset: J` 和 `default`。

原报告在这一组同时写了“驱动覆盖未启用”和“显示处于驱动覆盖状态”，两处文字矛盾。这里以原图 `default` 为依据，记录为游戏默认路径，不标记为 NVIDIA App 驱动覆盖。

![测试三指示器：J、default](cyberpunk2077/image13.png)

![测试三结果：平均 4.26 FPS](cyberpunk2077/image14.png)

## 测试四：驱动覆盖 K

NVIDIA App 选择预设 K，指示器显示 `Render Preset: K` 和 `nvapp_override`。结果页的游戏模型标签仍为“卷积神经网络”，这是游戏页面保留的设置标签，不能据此否定指示器记录的 K 覆盖状态。DLSS 画质为“超级性能”。

![NVIDIA App 选择 K](cyberpunk2077/image15.png)

![测试四指示器：K、nvapp_override](cyberpunk2077/image16.png)

![测试四结果：平均 4.22 FPS](cyberpunk2077/image17.png)

## 结论与适用范围

该设备的截图记录了游戏默认 E、游戏选择 Transformer Gen 1 后的 J，以及 NVIDIA App 覆盖 F、K；F、K 的指示器显示 `nvapp_override`。这支持“该测试环境下可以选择 DLSS，并观察到预设及驱动覆盖状态”的结论。

所提供结果中，F 为 11.70 FPS，J、K 约为 4.2 FPS。作者据此不建议在这台 MX450 的该配置下使用 J 或 K。由于 E 的画质档不同、每组只有一份结果且没有原生/FSR 对照，不据此宣称普遍性能增益、可玩帧率或所有 GTX GPU 的兼容性，也不推断 NVIDIA 配置异常的成因。

报告未记录测试日期、项目包版本、功耗/散热条件或重复运行统计；这些条件需要在后续对照测试中补充。
