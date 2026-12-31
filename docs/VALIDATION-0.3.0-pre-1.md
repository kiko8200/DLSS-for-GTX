# v0.3.0-pre-1 validation

Internal preview only. No GitHub push, tag or release was performed.

Verified on the local Windows x64 build host using Test-Preview.ps1:

- CreateDXGIFactory, CreateDXGIFactory1 and CreateDXGIFactory2 return successful HRESULTs and releasable COM factories in all four test cases.
- Unsupported executable: PatchResult=false and NO_PATCH_APPLIED.
- Synthetic executable named b1-win64-shipping.exe: executable-section test bytes match the existing Wukong pattern, bytes are changed to the expected patch, PatchResult=true and UNLOCK_PATCH_APPLIED.
- Enabled=0: patch still applies to the synthetic fixture; no dfg.log is created.
- Missing INI: patch still applies to the synthetic fixture; no dfg.log is created.
- Repeated factory and PatchResult calls produce one SESSION_START per process.
- PE dependency inspection lists only KERNEL32.dll; OptiScaler is not linked.
- System DXGI named export ordinals are preserved in the generated DEF.
- File version resource: 0.3.0-pre-1, with prerelease flag.

The synthetic fixture is not a real game. Actual game compatibility, NGX feature creation, DLSS frame evaluation, GPU output and performance have not been tested. Forwarding of the other system DXGI exports is generated but has not been exercised by this harness. Other Windows versions remain untested. Failed memory writes abort the patch pass; no automatic rollback is implemented.

Build output SHA256:
D566ECA68703A3D97E75E4CC47870ECBA533F6B1FCEED78399B92B483CBA5CFC
