param(
    [Parameter(Mandatory)][string]$OptiScalerDll,
    [Parameter(Mandatory)][string]$OptiPatcherAsi,
    [string]$Output = '.build/DLSS-for-GTX-v0.1.0-windows-x64.zip'
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem

$files = [ordered]@{
    'version.dll' = $OptiScalerDll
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

