# DLSS for GTX

[简体中文](README.md) | [English](README_EN.md)

[![Release](https://img.shields.io/github/v/release/kiko8200/DLSS-for-GTX?label=release&logo=github&logoColor=white)](https://github.com/kiko8200/DLSS-for-GTX/releases)
[![Platform](https://img.shields.io/badge/platform-Windows%20x64-0078D4?logo=windows&logoColor=white)](docs/VALIDATION-0.3.0.md)
[![API](https://img.shields.io/badge/API-DirectX%2011%20%7C%2012-blue)](docs/VALIDATION-0.3.0.md)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![NVIDIA DLSS](https://img.shields.io/badge/NVIDIA-DLSS-76B900?logo=nvidia&logoColor=white)](https://www.nvidia.com/en-us/geforce/technologies/dlss/)

An independent community compatibility project using game-specific OptiPatcher patches to expose a game's integrated DLSS options on selected NVIDIA GTX and contemporary GPUs. Compatibility depends on the device, driver and game version. This project is not affiliated with NVIDIA.

## Compatibility and testing

The standalone proxy currently targets Windows x64. Previous OptiScaler Vulkan and Linux/Wine/Proton support does not establish compatibility for this standalone version. Forwarded DXGI exports are generated from the build system; other Windows versions require verification. Devices and games still require individual testing. This project does not add hardware capabilities or an alternative upscaling backend. Avoid games running anti-cheat software.

### Target GPU range

| GPU | Current evidence |
| --- | --- |
| GeForce MX450 | Screenshots document a Cyberpunk 2077 test with the earlier OptiScaler setup; no v0.3.0 standalone DLL benchmark is available |
| GTX 10 series | Target range; requires validation by model, driver, and game version |
| GTX 16 series | Target range; requires validation by model, driver, and game version |
| Other MX series | Target range; requires validation by model, driver, and game version |
| CMP 30HX | Target range; requires validation by model, driver, and game version |
| P10X series | Target range; requires validation by model, driver, and game version |

This table carries forward the project's earlier target GPU list. Inclusion does not establish v0.3.0 compatibility. Whether a game exposes DLSS also depends on OptiPatcher support for that game version.

A user-provided pre-1 Black Myth: Wukong log confirmed two verified patch writes, followed by a short built-in benchmark run. This does not establish full stability, image quality or performance. The updated [MX450 report](docs/test-report/README_EN.md) documents Cyberpunk 2077 using an OptiScaler-based setup, not a direct v0.3.0 standalone benchmark. See [v0.3.0 validation](docs/VALIDATION-0.3.0.md).

## MX450 benchmark: Cyberpunk 2077

User-supplied benchmark screenshots: Lenovo Yoga 14sIHU 2021, MX450 2 GB, i5-11300H, 16 GB RAM, Windows 10, NVIDIA 621.01, game 2.51. Output: 1920 × 1080 windowed, low textures, frame generation, ray tracing and ray reconstruction off.

| Model selection | Indicator preset | DLSS quality | Average FPS | Minimum FPS | Maximum FPS | Result |
| --- | --- | --- | ---: | ---: | ---: | --- |
| Game CNN | E | Auto | 10.07 | 8.37 | 11.79 | [Screenshot](docs/test-report/cyberpunk2077/image9.png) |
| NVIDIA App override | F | Ultra Performance | 11.70 | 10.03 | 13.95 | [Screenshot](docs/test-report/cyberpunk2077/image12.png) |
| Game Transformer Gen 1 | J | Ultra Performance | 4.26 | 3.99 | 4.51 | [Screenshot](docs/test-report/cyberpunk2077/image14.png) |
| NVIDIA App override | K | Ultra Performance | 4.22 | 3.98 | 4.48 | [Screenshot](docs/test-report/cyberpunk2077/image17.png) |

One supplied result per configuration; minimum FPS is not 1% Low. E uses a different quality mode, so the E/F difference cannot be attributed solely to preset selection. No native-resolution or FSR FPS baseline was supplied. Screenshots use OptiScaler 0.9.5 and do not identify the project package version, so these are not direct v0.3.0 standalone measurements. See the [full report](docs/test-report/README_EN.md).

## Build and licenses

See [BUILD.md](BUILD.md). Original project code uses [MIT](LICENSE); included OptiPatcher code retains its [MIT license](vendor/OptiPatcher/LICENSE). Both full license texts are embedded as DLL RCDATA resources 101 (OptiPatcher) and 102 (project) to support single-DLL distribution. Earlier releases used OptiScaler. Its source and GPL-3.0 license are available from the [upstream v0.9.5 revision](https://github.com/optiscaler/OptiScaler/tree/90d9568d576d93ebb2d6c1c207596d21e9900651). v0.3.0 does not compile or link OptiScaler. See [license scope](LICENSE-SCOPE.md).
