param(
    [Parameter(Mandatory = $true)][string]$Version,
    [Parameter(Mandatory = $true)][int]$BuildNumber,
    [Parameter(Mandatory = $true)][string]$Owner,
    [Parameter(Mandatory = $true)][string]$Repository,
    [string]$MinimumVersion = '1.0.0',
    [int]$MinimumBuildNumber = 1,
    [string]$ReleaseNotes = 'Bug fixes and improvements.',
    [string]$ApkDirectory = 'build\app\outputs\flutter-apk',
    [string]$OutputPath = 'build\release-metadata\latest.json'
)

$ErrorActionPreference = 'Stop'
Set-Location (Split-Path -Parent $PSScriptRoot)

$apkDirectoryPath = Join-Path $PWD $ApkDirectory
if (-not (Test-Path $apkDirectoryPath)) {
    throw "APK directory not found: $apkDirectoryPath"
}

$architectureFiles = @{
    'arm64-v8a' = Get-ChildItem $apkDirectoryPath -Filter 'app-arm64-v8a-release.apk' -File -ErrorAction SilentlyContinue
    'armeabi-v7a' = Get-ChildItem $apkDirectoryPath -Filter 'app-armeabi-v7a-release.apk' -File -ErrorAction SilentlyContinue
    'x86_64' = Get-ChildItem $apkDirectoryPath -Filter 'app-x86_64-release.apk' -File -ErrorAction SilentlyContinue
}

$androidApks = [ordered]@{}
foreach ($architecture in $architectureFiles.Keys) {
    $apk = $architectureFiles[$architecture]
    if ($apk) {
        $hash = (Get-FileHash -LiteralPath $apk.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
        $tag = 'v' + $Version
        $androidApks[$architecture] = [ordered]@{
            url = "https://github.com/$Owner/$Repository/releases/download/$tag/$($apk.Name)"
            sha256 = $hash
            size = [int64]$apk.Length
        }
    }
}

if ($androidApks.Count -eq 0) {
    throw 'No recognized split APK files were found.'
}

$manifest = [ordered]@{
    appName = 'MtaaConnect'
    latestVersion = $Version
    latestBuildNumber = $BuildNumber
    minimumVersion = $MinimumVersion
    minimumBuildNumber = $MinimumBuildNumber
    releaseNotes = $ReleaseNotes
    androidApks = $androidApks
}

$outputFullPath = Join-Path $PWD $OutputPath
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $outputFullPath) | Out-Null
$json = $manifest | ConvertTo-Json -Depth 8
[System.IO.File]::WriteAllText(
    $outputFullPath,
    $json,
    [System.Text.UTF8Encoding]::new($false)
)

Write-Host "Release manifest written to $outputFullPath" -ForegroundColor Green
return Get-Item $outputFullPath
