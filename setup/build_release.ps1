$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$sourceDir = Join-Path $repoRoot 'Source-Code'
$apkDir = Join-Path $repoRoot 'apk'

if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
    Write-Error 'flutter is not recognized on PATH. Install Flutter and add flutter\bin to PATH before building.'
    exit 1
}

Push-Location $sourceDir
try {
    Write-Host 'Running flutter analyze...'
    flutter analyze

    Write-Host 'Running flutter test...'
    flutter test

    Write-Host 'Building release APK...'
    flutter build apk --release

    Write-Host 'Building release AAB...'
    flutter build appbundle --release
} finally {
    Pop-Location
}

$apkOut = Join-Path $apkDir 'workora-1.0.0.apk'
$aabOut = Join-Path $apkDir 'workora-1.0.0.aab'

Copy-Item (Join-Path $sourceDir 'build\app\outputs\flutter-apk\app-release.apk') $apkOut -Force
Copy-Item (Join-Path $sourceDir 'build\app\outputs\bundle\release\app-release.aab') $aabOut -Force

Write-Host 'Release artifacts created:'
Get-Item $apkOut, $aabOut |
    Select-Object Name, @{ Name = 'SizeMB'; Expression = { [math]::Round($_.Length / 1MB, 2) } }, Length |
    Format-Table -AutoSize
