# DLSS for GTX Test Report

[English](README.md) | [简体中文](README.zh-CN.md)

## Test setup

- **Computer:** Lenovo laptop equipped with an NVIDIA GeForce MX450.
- **Game:** *Black Myth: Wukong*.
- **Verification tool:** DLSS Indicator.
- **Purpose:** Observe the DLSS super-resolution preset reported while using the game's built-in DLSS and NVIDIA App driver overrides.

The author observed that a configuration apparently omitted by NVIDIA caused a behavior issue. On this MX450 system, NVIDIA App allowed the DLSS super-resolution model to be changed, although this control is normally grayed out and unavailable. Other GTX GPUs may allow the model to be changed with NVIDIA Profile Inspector (NVPI).

The original report notes that when DLSS super resolution is run through hooks such as OptiScaler or HelixSR, the DLSS Indicator does not display a detected preset even when the game still uses its built-in DLSS model, as in the HelixSR case. In these tests, the indicator displayed a preset only with the game's built-in DLSS active and, where applicable, an NVIDIA App driver override applied.

## Test 1: NVIDIA App set to use the 3D application setting

1. In NVIDIA App, set the DLSS super-resolution model to **Use 3D application setting** and launch the game.
2. Press `Insert` and confirm the OptiScaler overlay reports **Spoof: NO**.
3. Enable DLSS in the game and run its built-in benchmark.
4. The DLSS Indicator detected preset **F**.

![NVIDIA App using the 3D application setting, with preset F shown](image1.png)

## Test 2: NVIDIA App driver override set to preset E

1. Set the NVIDIA App DLSS super-resolution model to **Preset E** and launch the game.
2. Press `Insert` and confirm the OptiScaler overlay reports **Spoof: NO**.
3. Confirm that the driver override is active.
4. Enable DLSS in the game and run its built-in benchmark.
5. The DLSS Indicator detected preset **E** and reported the driver-override state.

## Test 3: NVIDIA App driver override set to preset K

1. Set the NVIDIA App DLSS super-resolution model to **Preset K** and launch the game.
2. Press `Insert` and confirm the OptiScaler overlay reports **Spoof: NO**.
3. Confirm that the driver override is active.
4. Enable DLSS in the game and run its built-in benchmark.
5. The DLSS Indicator detected preset **K** and reported the driver-override state.

**Observation:** Frame rate dropped substantially with preset K in this test. The author does not recommend using it in this configuration.

![NVIDIA App DLSS model settings showing preset K](image2.png)

![DLSS Indicator enabled and frame-generation indicator disabled](image3.png)

## Conclusion

According to this test, after the in-game DLSS option is exposed, DLSS can be used like the game's normal DLSS option, including with NVIDIA App driver overrides.

*So, NVIDIA?*
