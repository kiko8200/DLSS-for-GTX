# SPDX-License-Identifier: MIT
[CmdletBinding()]
param(
    [string]$Dll = (Join-Path $PSScriptRoot '.build/runtime-0.3.0/dxgi.dll'),
    [string]$Output = (Join-Path $PSScriptRoot '../releases/0.3.0/DLSS-for-GTX-v0.3.0-windows-x64.zip')
)
$ErrorActionPreference = 'Stop'
$source = (Get-Item -LiteralPath $Dll).FullName
if ((Get-Item -LiteralPath $source).VersionInfo.ProductVersion -ne '0.3.0') { throw 'Expected a v0.3.0 DLL.' }
$archivePath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Output)
[void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($archivePath))
# Create mode refuses to silently overwrite an existing release archive.
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [IO.Compression.ZipFile]::Open($archivePath, [IO.Compression.ZipArchiveMode]::Create)
try { [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive, $source, 'dxgi.dll') }
finally { $archive.Dispose() }
Write-Output $archivePath
