# DLSS for GTX

[简体中文](README_ZH.md)

An independent community compatibility project intended to enable in-game DLSS super resolution on selected NVIDIA GTX GPUs. Version 0.1.0 packages OptiScaler 0.9.5, OptiPatcher, and a project-specific configuration for testing. This project is not affiliated with NVIDIA.

## Download and install

1. Download `DLSS-for-GTX-v0.1.0-windows-x64.zip` from this repository's GitHub Releases.
2. Extract the archive into the game directory containing the Windows x64 game executable. Preserve the `plugins` folder structure. Back up any files with matching names before installation.
3. Launch the game and select DLSS in its graphics settings. Press `Insert` to open the OptiScaler overlay. `(OP)` beside the game title indicates that OptiPatcher reports its patch was applied. `Spoof: OFF` indicates that the overlay reports GPU spoofing is disabled.

| File | Purpose |
| --- | --- |
| `version.dll` | OptiScaler 0.9.5 loaded under a Windows DLL proxy name |
| `OptiScaler.ini` | Project configuration that enables ASI plugin loading and disables frame generation and related GPU spoofing options |
| `plugins/OptiPatcher.asi` | Exposes DLSS inputs in supported game versions |

## Compatibility and testing

Designed for Windows 10 and 11. Game compatibility depends on the specific game version. See the [OptiPatcher game support list](https://github.com/optiscaler/OptiPatcher/blob/4acc9a65a67d71c36c54a738682b0fcab8b73340/GameSupport.md). Version 0.1 focuses on super resolution. Frame generation and DLSS 5 are outside this release's scope. Do not use this project with games running anti-cheat software.

Target hardware includes NVIDIA GTX 10 and 16 series, selected MX series GPUs, CMP 30HX, and P10X. Compatibility should be verified for each device, driver, and game version.

The project author tested on a Lenovo laptop with a GeForce MX450 using the built-in benchmark in *Black Myth: Wukong* and a DLSS indicator. The game showed preset F with default settings. With NVIDIA App driver overrides, the indicator showed presets E and K. Preset K significantly reduced frame rate in that test. Preset availability and performance may vary by device and driver.

## Uninstall

Close the game and remove the three files included in the package. Restore any backups if installation replaced files that were already present.

## Source and licenses

See [BUILD.md](BUILD.md) for source revisions, dependency setup, and packaging instructions. The included OptiScaler source is licensed under [GPL-3.0](vendor/OptiScaler/LICENSE). OptiPatcher is licensed under [MIT](vendor/OptiPatcher/LICENSE). Third-party component notices and license files are preserved with the upstream source.
