param(
    [switch]$SkipAnalysis,
    [string]$Owner = '',
    [string]$Repository = 'mtaaconnect-releases',
    [string]$ManifestUrl = ''
)

$ErrorActionPreference = 'Stop'
Set-Location (Split-Path -Parent $PSScriptRoot)

function Write-Step([string]$Message) {
    Write-Host "[MtaaConnect] $Message" -ForegroundColor Cyan
}

Write-Step 'Checking Flutter availability...'
$flutter = Get-Command flutter -ErrorAction SilentlyContinue
if (-not $flutter) {
    throw 'Flutter is not available in PATH. Install Flutter or add flutter/bin to PATH.'
}

Write-Step 'Resolving Flutter dependencies...'
flutter pub get
if ($LASTEXITCODE -ne 0) { throw 'flutter pub get failed.' }

if (-not $SkipAnalysis) {
    Write-Step 'Running Flutter analysis...'
    flutter analyze
    if ($LASTEXITCODE -ne 0) { throw 'flutter analyze failed.' }
}

Write-Step 'Building release split APKs...'
$buildArguments = @('build', 'apk', '--release', '--split-per-abi')
if ($Owner) { $buildArguments += "--dart-define=MTAA_RELEASE_OWNER=$Owner" }
if ($Repository) { $buildArguments += "--dart-define=MTAA_RELEASE_REPO=$Repository" }
if ($ManifestUrl) { $buildArguments += "--dart-define=MTAA_RELEASE_MANIFEST_URL=$ManifestUrl" }
flutter @buildArguments
if ($LASTEXITCODE -ne 0) { throw 'Flutter Android release build failed.' }

$apkDirectory = Join-Path $PWD 'build\app\outputs\flutter-apk'
if (-not (Test-Path $apkDirectory)) {
    throw "Expected APK output directory was not created: $apkDirectory"
}

$actualApks = Get-ChildItem $apkDirectory -Filter '*.apk' -File
if ($actualApks.Count -eq 0) {
    throw 'Flutter completed without producing any APK files.'
}

Write-Step 'Generated APKs:'
$actualApks | Sort-Object Name | ForEach-Object {
    Write-Host ('  {0} ({1:N1} MB)' -f $_.Name, ($_.Length / 1MB))
}

return $actualApks
