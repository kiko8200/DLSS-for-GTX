# DLSS for GTX benchmark report

[简体中文](README.md) | [English](README.en.md)

Updated from the user's new 测试报告.docx, covering Cyberpunk 2077 2.51. This setup uses OptiScaler 0.9.5-final (90d9568) with Spoof: Off. The report does not identify the DLSS-for-GTX package version; it is not a direct benchmark of the standalone v0.3.0 DLL. The default, detailed report is [Chinese](README.md), with all original screenshots.

## Environment

Lenovo Yoga 14sIHU 2021; NVIDIA GeForce MX450 2 GB (1906 MB reported by the game); Intel Core i5-11300H @ 3.10 GHz; 16 GB RAM; Windows 10 Pro 10.0.19045; NVIDIA driver 621.01. D3D12, 1920 × 1080 windowed, custom graphics settings and low textures. VSync, FPS limit, frame generation, ray tracing and DLSS ray reconstruction are off; DLSS sharpness is 0.50.

The author could edit DLSS model presets in NVIDIA App on this MX450. The suggested cause of this behavior and possible Profile Inspector use on other GTX GPUs have not been established by these tests.

## Results

Values are transcribed from the built-in benchmark result screenshots. One result was supplied per configuration; minimum FPS is not 1% Low.

| Test | NVIDIA App model setting | Game model label | Indicator preset | DLSS quality | Average FPS | Minimum FPS | Maximum FPS | Seconds | Frames | Result |
| --- | --- | --- | --- | --- | ---: | ---: | ---: | ---: | ---: | --- |
| 1 | Use 3D application setting | CNN | E | Auto | 10.07 | 8.37 | 11.79 | 96.84 | 975 | [Screenshot](cyberpunk2077/image9.png) |
| 2 | Override F | CNN | F | Ultra Performance | 11.70 | 10.03 | 13.95 | 83.56 | 978 | [Screenshot](cyberpunk2077/image12.png) |
| 3 | Use 3D application setting | Transformer Gen 1 | J | Ultra Performance | 4.26 | 3.99 | 4.51 | 228.09 | 972 | [Screenshot](cyberpunk2077/image14.png) |
| 4 | Override K | CNN (game page label) | K | Ultra Performance | 4.22 | 3.98 | 4.48 | 230.73 | 974 | [Screenshot](cyberpunk2077/image17.png) |

E uses Auto while F/J/K use Ultra Performance. The E indicator capture shows 1280 × 720 input; F/J/K captures show 640 × 360 input, all at 1920 × 1080 output. These captures do not prove constant input resolution throughout each run. The E/F FPS difference cannot be attributed solely to the preset. No native or FSR FPS baseline was supplied.

## Preset and override evidence

- E: game CNN, indicator shows E and default. [Indicator](cyberpunk2077/image8.png).
- F: NVIDIA App override, indicator shows F and nvapp_override. [App setting](cyberpunk2077/image10.png), [indicator](cyberpunk2077/image11.png).
- J: NVIDIA App uses the 3D application setting with driver override disabled. The game uses Transformer Gen 1 and Ultra Performance. The indicator shows J and default, confirming that no driver override is active. [Indicator](cyberpunk2077/image13.png).
- K: NVIDIA App override, indicator shows K and nvapp_override, although the game result page retains the CNN label. [App setting](cyberpunk2077/image15.png), [indicator](cyberpunk2077/image16.png). The game label does not negate the observed override.

## Conclusion and limits

The captures document E/J selection through the game and F/K through NVIDIA App overrides on this system. J and K average approximately 4.2 FPS; the author advises against these presets on this configuration. These results do not establish general GTX compatibility, playable performance, or a universal performance gain.

The source does not specify the test date, package version, power/thermal conditions or repeated-run statistics. The source's broader observations about indicator behavior with other loading tools should not be treated as universal rules. All original evidence and setup captures are included in the [detailed Chinese report](README.md).
