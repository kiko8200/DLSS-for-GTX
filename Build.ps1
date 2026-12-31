[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$repo = $PSScriptRoot
$vswhere = "${env:ProgramFiles(x86)}/Microsoft Visual Studio/Installer/vswhere.exe"
$vs = & $vswhere -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
if (!$vs) { throw 'MSVC x64 build tools are required.' }
Import-Module "$vs/Common7/Tools/Microsoft.VisualStudio.DevShell.dll"
Enter-VsDevShell -VsInstallPath $vs -SkipAutomaticLocation -DevCmdArguments '-arch=x64 -host_arch=x64'
$build = Join-Path $repo '.build/standalone-0.3.0'
$out = Join-Path $repo '.build/runtime-0.3.0'
New-Item -ItemType Directory -Force $build,$out | Out-Null
$vendor = Join-Path $repo 'vendor/OptiPatcher/OptiPatcher'
$src = Join-Path $repo 'src/standalone'
$ordinals = @{}
$exports = @(& dumpbin /nologo /exports "$env:windir/System32/dxgi.dll" | ForEach-Object {
    if ($_ -match '^\s+(\d+)\s+[0-9A-F]+\s+[0-9A-F]+\s+(\w+)') { $ordinals[$Matches[2]] = [int]$Matches[1]; $Matches[2] }
})
if ($LASTEXITCODE -ne 0 -or $exports.Count -lt 3) { throw 'Cannot inspect system DXGI exports.' }
$asm = @('option casemap:none', 'EXTERN DfgInitialize:PROC', 'EXTERN dfgTargets:QWORD', '.code')
$def = @('LIBRARY dxgi', 'EXPORTS')
for ($i=0; $i -lt $exports.Count; $i++) {
    $name = $exports[$i]
    $def += "  $name=dfg_$i @$($ordinals[$name])"
    $asm += @("dfg_$i PROC FRAME", 'sub rsp, 0A8h', '.allocstack 0A8h', '.endprolog',
        'mov [rsp+20h], rcx','mov [rsp+28h], rdx','mov [rsp+30h], r8','mov [rsp+38h], r9',
        'movdqu [rsp+40h], xmm0','movdqu [rsp+50h], xmm1','movdqu [rsp+60h], xmm2','movdqu [rsp+70h], xmm3',
        'call DfgInitialize',
        'mov rcx, [rsp+20h]','mov rdx, [rsp+28h]','mov r8, [rsp+30h]','mov r9, [rsp+38h]',
        'movdqu xmm0, [rsp+40h]','movdqu xmm1, [rsp+50h]','movdqu xmm2, [rsp+60h]','movdqu xmm3, [rsp+70h]',
        'add rsp, 0A8h', "jmp QWORD PTR [dfgTargets+$($i*8)]", "dfg_$i ENDP")
}
$asm += 'END'
$asm | Set-Content "$build/Forward.asm" -Encoding ascii
$def | Set-Content "$build/dxgi.def" -Encoding ascii
$names = ($exports | ForEach-Object { '"' + $_ + '"' }) -join ','
@"
#include <windows.h>
extern "C" {
FARPROC dfgTargets[$($exports.Count)]{};
const char* dfgNames[] = {$names};
extern const unsigned dfgExportCount = $($exports.Count);
}
"@ | Set-Content "$build/Exports.cpp" -Encoding ascii
# Correct upstream scanner's one-byte overread only in the generated build copy.
(Get-Content "$vendor/Scanner.cpp" -Raw).Replace('dataStart + maxSize + 1','dataStart + maxSize') | Set-Content "$build/Scanner.cpp" -Encoding utf8
Push-Location $build
try {
    & ml64 /nologo /c /FoForward.obj Forward.asm
    if ($LASTEXITCODE) { throw 'Assembly failed.' }
    $licensePath = (Join-Path $repo 'vendor/OptiPatcher/LICENSE').Replace('\','/')
    $projectLicense = (Join-Path $repo 'LICENSE').Replace('\','/')
    $resource = (Get-Content "$src/Version.rc" -Raw) + "`n101 RCDATA `"$licensePath`"`n102 RCDATA `"$projectLicense`"`n"
    $resource | Set-Content Version.rc -Encoding ascii
    & rc /nologo /fo Version.res Version.rc
    if ($LASTEXITCODE) { throw 'Version resource compilation failed.' }
    & cl /nologo /utf-8 /std:c++20 /EHsc /O2 /MT /W4 /DUNICODE /D_UNICODE /DNOMINMAX /LD "/I$vendor" "/I$src" "/FI$src/Runtime.h" "$src/Runtime.cpp" "$src/PatchWriter.cpp" "$vendor/Util.cpp" Scanner.cpp Exports.cpp Forward.obj Version.res /link /DEF:dxgi.def "/OUT:$out/dxgi.dll" /INCREMENTAL:NO
    if ($LASTEXITCODE) { throw 'Compilation failed.' }
} finally { Pop-Location }
Get-FileHash "$out/dxgi.dll" -Algorithm SHA256
Write-Host "v0.3.0 build: $out (no publication performed)"
