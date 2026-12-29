# Lifex-AI local source packager
# Created: 2026-12-29
# Purpose: create a source ZIP for review; does not modify the selected project.
# Run from PowerShell: .\\PACKAGE_LOCAL_SOURCE_2026-12-29.ps1

$ErrorActionPreference = 'Stop'

Write-Host ""
Write-Host "Lifex-AI source packager — read-only"
Write-Host "Enter the FULL path to your local Flutter project folder (the folder containing pubspec.yaml)."
$projectPath = Read-Host "Project folder"

if ([string]::IsNullOrWhiteSpace($projectPath)) {
    throw "No project path was supplied. Nothing was changed."
}

$root = (Resolve-Path -LiteralPath $projectPath).Path
$pubspec = Join-Path $root "pubspec.yaml"
if (-not (Test-Path -LiteralPath $pubspec -PathType Leaf)) {
    throw "pubspec.yaml was not found in the selected folder. Select the Lifex-AI Flutter project folder. Nothing was changed."
}

$desktop = [Environment]::GetFolderPath('Desktop')
if ([string]::IsNullOrWhiteSpace($desktop) -or -not (Test-Path -LiteralPath $desktop)) {
    $desktop = $env:USERPROFILE
}
$stamp = Get-Date -Format "yyyy-MM-dd_HHmm"
$zipPath = Join-Path $desktop "Lifex-AI-local-source-$stamp.zip"

# Exclude generated/cache folders, version-control internals, built APKs,
# archives, and common local secret/keystore files. Source and assets remain.
$excludedDirs = @(
    '.git', '.dart_tool', 'build', '.gradle', '.idea',
    'node_modules', '.pytest_cache', '.mypy_cache', '.venv',
    'venv', 'Pods'
)
$excludedFileNames = @(
    'local.properties', 'key.properties', 'secrets.properties'
)
$excludedExtensions = @(
    '.apk', '.aab', '.jks', '.keystore', '.p12', '.pfx', '.pem',
    '.zip', '.7z', '.rar', '.log'
)

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$stream = [System.IO.File]::Open($zipPath, [System.IO.FileMode]::CreateNew)
$archive = [System.IO.Compression.ZipArchive]::new(
    $stream,
    [System.IO.Compression.ZipArchiveMode]::Create,
    $false
)

$count = 0
$totalBytes = [int64]0
try {
    $files = Get-ChildItem -LiteralPath $root -File -Recurse -Force
    foreach ($file in $files) {
        $relative = $file.FullName.Substring($root.Length).TrimStart([char[]]@('\','/'))
        $segments = $relative -split '[\\/]'

        if ($segments | Where-Object { $excludedDirs -contains $_ }) { continue }
        if ($excludedFileNames -contains $file.Name) { continue }
        if ($file.Name -like '.env*') { continue }
        if ($excludedExtensions -contains $file.Extension.ToLowerInvariant()) { continue }

        $entryName = $relative -replace '\\','/'
        [void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
            $archive, $file.FullName, $entryName,
            [System.IO.Compression.CompressionLevel]::Optimal
        )
        $count++
        $totalBytes += $file.Length
    }
}
finally {
    $archive.Dispose()
    $stream.Dispose()
}

$zipInfo = Get-Item -LiteralPath $zipPath
$sizeMB = [math]::Round($zipInfo.Length / 1MB, 2)

Write-Host ""
Write-Host "ZIP created: $zipPath"
Write-Host "Files included: $count"
Write-Host "Compressed size: $sizeMB MB"
Write-Host "Original included-file size: $([math]::Round($totalBytes / 1MB, 2)) MB"

if ($zipInfo.Length -gt 512MB) {
    Write-Warning "The ZIP is larger than 512 MB. Do not upload yet; tell the assistant the exact size so we can choose a safe split strategy."
}
else {
    Write-Host "The ZIP is within the approximate 512 MB upload ceiling. Review it for private information before uploading."
}

Write-Host "The selected source folder was read only; no source files were changed."
