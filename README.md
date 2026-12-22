# DLSS for GTX

[English](README.md) | [简体中文](README_ZH.md)

[![Release](https://img.shields.io/github/v/release/kiko8200/DLSS-for-GTX?label=release&logo=github&logoColor=white)](https://github.com/kiko8200/DLSS-for-GTX/releases)
[![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20Linux%20%28Wine%2FProton%29-blue?logo=linux&logoColor=white)](vendor/OptiScaler/setup_linux.sh)
[![API](https://img.shields.io/badge/API-DX11%20%7C%20DX12%20%7C%20Vulkan-blue)](vendor/OptiScaler/README.md#supported-upscalers)
[![NVIDIA DLSS](https://img.shields.io/badge/NVIDIA-DLSS-76B900?logo=nvidia&logoColor=white)](https://www.nvidia.com/en-us/geforce/technologies/dlss/)
[![OptiScaler](https://img.shields.io/badge/OptiScaler-0.9.5-green)](vendor/OptiScaler/README.md)


An independent community project intended to enable games to use NVIDIA's official DLSS Super Resolution on selected NVIDIA GTX GPUs. OptiPatcher applies game-specific patches that expose the game's DLSS options. When DLSS is selected, rendering uses the game's integrated NVIDIA DLSS implementation. OptiScaler 0.9.5 is included to load `OptiPatcher.asi` and provide an overlay for checking plugin status and confirming that GPU spoofing is off. It does not replace the game's DLSS implementation in this setup. This project is not affiliated with NVIDIA.

## Download and install

1. Download `DLSS-for-GTX-v0.2.0-windows-x64.zip` from this repository's GitHub Releases.
2. Extract the archive directly into the directory containing the game executable (.exe), so that dxgi.dll and OptiScaler.ini sit alongside that executable. Preserve the `plugins` folder structure. Back up any files with matching names before installation.
On Linux with Wine/Proton, configure the dxgi DLL override for this package using WINEDLLOVERRIDES="dxgi=n,b" %COMMAND% in the Steam launch options.

3. Launch the game and select DLSS in its graphics settings. Press `Insert` to open the OptiScaler overlay. `(OP)` beside the game title indicates that OptiPatcher reports its patch was applied. `Spoof: OFF` indicates that the overlay reports GPU spoofing is disabled.

| File | Purpose |
| --- | --- |
| `dxgi.dll` | OptiScaler 0.9.5, used to load the ASI plugin and display status in its overlay |
| `OptiScaler.ini` | Enables ASI plugin loading and keeps frame generation and GPU spoofing disabled for this setup |
| `plugins/OptiPatcher.asi` | Applies game-specific patches to expose the game DLSS options in supported versions |

The archive also includes `Uninstall.bat`, `Uninstall.sh`, and component license files.

## Compatibility and testing

The bundled OptiScaler 0.9.5 provides the platform and graphics API baseline: Windows, Linux through Wine/Proton, and DirectX 11, DirectX 12, and Vulkan. Actual DLSS availability also depends on the game, the applicable OptiPatcher patch, and the NVIDIA driver. The upstream API list describes OptiScaler capabilities; each game and API path still requires verification with this package. See the [upstream API documentation](vendor/OptiScaler/README.md#supported-upscalers) and [Linux setup script](vendor/OptiScaler/setup_linux.sh). Game compatibility depends on the specific game version. See the [OptiPatcher game support list](https://github.com/optiscaler/OptiPatcher/blob/4acc9a65a67d71c36c54a738682b0fcab8b73340/GameSupport.md). Version 0.2.0 focuses on super resolution. Frame generation and DLSS 5 are outside this release's scope. Do not use this project with games running anti-cheat software.

Target hardware includes NVIDIA GTX 10 and 16 series, selected MX series GPUs, CMP 30HX, and P10X. Compatibility should be verified for each device, driver, and game version.

A special-case test was conducted on a Lenovo laptop with a GeForce MX450. On this system, an unexpected NVIDIA configuration issue left the DLSS model control editable in NVIDIA App, although it is normally unavailable. In *Black Myth: Wukong*, the DLSS Indicator reported preset F with the game setting, and presets E and K with NVIDIA App driver overrides. Preset K significantly reduced frame rate in this test. These observations apply to this laptop and configuration, and may not represent other GPUs. See the [full MX450 test report](docs/test-report/README.md) for the procedures, screenshots, and results.

## Uninstall

Close the game. On Windows, run `Uninstall.bat` from the game executable directory. On Linux, run `sh ./Uninstall.sh` in that directory and remove the `dxgi` Wine/Proton override. The scripts remove the packaged runtime files, license files, and uninstall scripts. Shared directories are removed only when empty. Restore any backups if installation replaced files that were already present.

When upgrading from v0.1.0, remove its `version.dll` before extracting v0.2.0. Back up existing files with matching names before installation.

## Source and licenses

Original packaging and uninstall scripts use the [MIT license](LICENSE). See [license scope](LICENSE-SCOPE.md) for component licensing.

See [BUILD.md](BUILD.md) for source revisions, dependency setup, and packaging instructions. The included OptiScaler source is licensed under [GPL-3.0](vendor/OptiScaler/LICENSE). OptiPatcher is licensed under [MIT](vendor/OptiPatcher/LICENSE). Third-party component notices and license files are preserved with the upstream source.
