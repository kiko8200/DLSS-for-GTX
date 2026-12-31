# DLSS for GTX

[English](README.md) | [简体中文](README_ZH.md)

An independent community compatibility project using game-specific OptiPatcher patches to expose a game's integrated DLSS options on selected NVIDIA GTX and contemporary GPUs. Compatibility depends on the device, driver and game version. This project is not affiliated with NVIDIA.

## Install v0.3.0

Starting with v0.3.0, a single `dxgi.dll` includes OptiPatcher. OptiScaler, external ASI plugins, INI configuration and the OptiScaler overlay are no longer required. The release ZIP contains only `dxgi.dll`.

1. Download the v0.3.0 `dxgi.dll` or `DLSS-for-GTX-v0.3.0-windows-x64.zip` from [Releases](https://github.com/kiko8200/DLSS-for-GTX/releases), when published.
2. Close the game and place `dxgi.dll` beside its actual Windows x64 executable. Back up existing files; do not overwrite another tool's proxy.
3. Launch the game. On the first DXGI call, the DLL automatically creates or appends to `dfg.log` beside itself. A newly generated log, or new `SESSION_START` / `DLL_LOADED` entries, confirms this component loaded. The directory must be writable.
4. Check `PATCH_SUMMARY`: `UNLOCK_PATCH_APPLIED` confirms the unlock patch was applied; `NO_PATCH_APPLIED` means no patch was applied, possibly because the game or version is unsupported. Loading and patch success are distinct. Select DLSS in the game settings.

Logging is always enabled without an INI switch. It records initialization, DXGI forwarding and patch results, with no periodic gameplay logging or DLSS frame execution detection. Each launch usually appends less than 1 KB, but repeated launches accumulate. Delete the log with the game closed to reset it; the next run recreates it. An old log alone does not confirm the current launch loaded the DLL; check timestamps or new session entries.

## Upgrade and uninstall

Before upgrading from v0.1/v0.2 or pre-1, close the game, back up and remove the old files installed by this project: `version.dll` or `dxgi.dll`, `OptiScaler.ini`, `plugins/OptiPatcher.asi`, and `dfg-log.ini`. Leave other tools' files intact. v0.3.0 ignores `dfg-log.ini`.

To uninstall v0.3.0, close the game and delete the installed `dxgi.dll` and generated `dfg.log`. Restore any original DLL backup if applicable.

## Compatibility and testing

The standalone proxy currently targets Windows x64. Previous OptiScaler Vulkan and Linux/Wine/Proton support does not establish compatibility for this standalone version. Forwarded DXGI exports are generated from the build system; other Windows versions require verification. Devices and games still require individual testing. This project does not add hardware capabilities or an alternative upscaling backend. Avoid games running anti-cheat software.

A user-provided pre-1 Black Myth: Wukong log confirmed two verified patch writes, followed by a short built-in benchmark run. This does not establish full stability, image quality or performance. The historical [MX450 report](docs/test-report/README.md) covers an earlier setup. See [v0.3.0 validation](docs/VALIDATION-0.3.0.md).

## Build and licenses

See [BUILD.md](BUILD.md). Original project code uses [MIT](LICENSE); included OptiPatcher code retains its [MIT license](vendor/OptiPatcher/LICENSE). Both full license texts are embedded as DLL RCDATA resources 101 (OptiPatcher) and 102 (project) to support single-DLL distribution. Historical OptiScaler sources retain GPL-3.0 but are not built into v0.3.0. See [license scope](LICENSE-SCOPE.md).
