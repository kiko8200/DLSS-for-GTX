# SPDX-License-Identifier: MIT
param(
    [Parameter(Mandatory)][string]$OptiScalerDll,
    [Parameter(Mandatory)][string]$OptiPatcherAsi,
    [string]$Output = (Join-Path $PSScriptRoot '../releases/0.2.0/DLSS-for-GTX-v0.2.0-windows-x64.zip')
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem

$files = [ordered]@{
    'dxgi.dll' = $OptiScalerDll
    'Uninstall.bat' = Join-Path $PSScriptRoot 'scripts/Uninstall.bat'
    'Uninstall.sh' = Join-Path $PSScriptRoot 'scripts/Uninstall.sh'
    'licenses/DLSS-for-GTX-MIT.txt' = Join-Path $PSScriptRoot 'LICENSE'
    'OptiScaler.ini' = Join-Path $PSScriptRoot 'config/OptiScaler.ini'
    'plugins/OptiPatcher.asi' = $OptiPatcherAsi
    'licenses/OptiScaler-GPL-3.0.txt' = Join-Path $PSScriptRoot 'vendor/OptiScaler/LICENSE'
    'licenses/OptiPatcher-MIT.txt' = Join-Path $PSScriptRoot 'vendor/OptiPatcher/LICENSE'
    'licenses/Source.txt' = Join-Path $PSScriptRoot 'config/Source.txt'
}

foreach ($entryName in @($files.Keys)) {
    $files[$entryName] = (Get-Item -LiteralPath $files[$entryName]).FullName
}

$archivePath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Output)
[void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($archivePath))
$archive = [IO.Compression.ZipFile]::Open($archivePath, [IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($entry in $files.GetEnumerator()) {
        [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive, $entry.Value, $entry.Key)
    }
}
finally {
    $archive.Dispose()
}
Write-Output $archivePath

