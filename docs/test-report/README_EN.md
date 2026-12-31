# DLSS for GTX benchmark report

[简体中文](README.md) | [English](README_EN.md)

Updated from the user's new 测试报告.docx, covering Cyberpunk 2077 2.51. This setup uses OptiScaler 0.9.5-final (90d9568) with Spoof: Off. The report does not identify the DLSS-for-GTX package version; it is not a direct benchmark of the standalone v0.3.0 DLL. The original screenshots are included below in both language versions.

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

The source does not specify the test date, package version, power/thermal conditions or repeated-run statistics. The source's broader observations about indicator behavior with other loading tools should not be treated as universal rules. The original evidence and setup captures are reproduced below.

## Original screenshots

The screenshots below retain the original report's evidence in test order. On-screen labels are in Chinese.

![DLSS Super Resolution indicator enabled; frame generation indicator disabled](cyberpunk2077/image1.png)

<details>
<summary>Device, driver, and pre-test setup</summary>

![System information with the original report's redactions preserved](cyberpunk2077/image2.jpeg)

![NVIDIA App driver version 621.01](cyberpunk2077/image3.png)

![NVIDIA App using the 3D application setting](cyberpunk2077/image4.png)

![Game settings before unlock showing FSR 2.1](cyberpunk2077/image5.png)

![Game settings after unlock showing DLSS options](cyberpunk2077/image6.png)

</details>

### Test 1: Game setting, preset E

![OptiScaler status with Spoof Off and DLSS indicator preset E](cyberpunk2077/image7.png)

![DLSS indicator showing E, default, and 1280 × 720 input](cyberpunk2077/image8.png)

![Benchmark result with 10.07 average FPS](cyberpunk2077/image9.png)

### Test 2: NVIDIA App override, preset F

![NVIDIA App selecting preset F](cyberpunk2077/image10.png)

![DLSS indicator showing F and nvapp_override](cyberpunk2077/image11.png)

![Benchmark result with 11.70 average FPS](cyberpunk2077/image12.png)

### Test 3: Game Transformer Gen 1, preset J

![DLSS indicator showing J and default](cyberpunk2077/image13.png)

![Benchmark result with 4.26 average FPS](cyberpunk2077/image14.png)

### Test 4: NVIDIA App override, preset K

![NVIDIA App selecting preset K](cyberpunk2077/image15.png)

![DLSS indicator showing K and nvapp_override](cyberpunk2077/image16.png)

![Benchmark result with 4.22 average FPS](cyberpunk2077/image17.png)
