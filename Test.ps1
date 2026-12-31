[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$repo = $PSScriptRoot
$vswhere = "${env:ProgramFiles(x86)}/Microsoft Visual Studio/Installer/vswhere.exe"
$vs = & $vswhere -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
Import-Module "$vs/Common7/Tools/Microsoft.VisualStudio.DevShell.dll"
Enter-VsDevShell -VsInstallPath $vs -SkipAutomaticLocation -DevCmdArguments '-arch=x64 -host_arch=x64'
$test = Join-Path $repo '.build/standalone-tests-0.3.0'
New-Item -ItemType Directory -Force $test | Out-Null
& cl /nologo /utf-8 /std:c++20 /EHsc /MT "$repo/src/standalone/SmokeTest.cpp" "/Fe:$test/smoke.exe" "/Fo:$test/smoke.obj" /link /INCREMENTAL:NO
if ($LASTEXITCODE) { throw 'Smoke harness compilation failed.' }
foreach ($case in @('unsupported','matched','legacy-disabled-ini')) {
    $dir = Join-Path $test $case
    New-Item -ItemType Directory -Force $dir | Out-Null
    Copy-Item "$repo/.build/runtime-0.3.0/dxgi.dll" "$dir/dxgi.dll" -Force
    if ($case -eq 'legacy-disabled-ini') { "[Log]`nEnabled=0" | Set-Content "$dir/dfg-log.ini" }
    if (Test-Path "$dir/dfg.log") { Remove-Item -LiteralPath "$dir/dfg.log" }
    $name = if($case -eq 'unsupported'){'smoke.exe'}else{'b1-win64-shipping.exe'}
    Copy-Item "$test/smoke.exe" "$dir/$name" -Force
    $expected = if($case -eq 'unsupported'){0}else{1}
    foreach ($run in 1..2) {
        & "$dir/$name" "$dir/dxgi.dll" $expected
        if($LASTEXITCODE) { throw "Smoke test failed: $case ($LASTEXITCODE)" }
        $log = Get-Content "$dir/dfg.log" -Raw
        if ([regex]::Matches($log, 'SESSION_START').Count -ne $run) { throw 'Incorrect session count.' }
        $status = if($expected){'UNLOCK_PATCH_APPLIED'}else{'NO_PATCH_APPLIED'}
        if($log -notmatch "status=$status" -or $log -notmatch 'DXGI_FORWARDING_READY' -or $log -notmatch 'version=0.3.0 architecture') { throw "Log assertion failed: $case" }
        if($log -match 'DLSS_RUNTIME') { throw 'Removed runtime message is still present.' }
    }
    Write-Host "PASS: $case; automatic logging and append across two launches"
}
& dumpbin /nologo /dependents "$repo/.build/runtime-0.3.0/dxgi.dll"
if($LASTEXITCODE) { throw 'Dependency inspection failed.' }
