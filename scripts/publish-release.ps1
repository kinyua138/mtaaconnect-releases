param(
    [Parameter(Mandatory = $true)][string]$Version,
    [Parameter(Mandatory = $true)][int]$BuildNumber,
    [Parameter(Mandatory = $true)][string]$Owner,
    [string]$Repository = 'mtaaconnect-releases',
    [string]$MinimumVersion = '1.0.0',
    [int]$MinimumBuildNumber = 1,
    [string]$ReleaseNotes = 'Bug fixes and improvements.',
    [switch]$SkipAnalysis
)

$ErrorActionPreference = 'Stop'
Set-Location (Split-Path -Parent $PSScriptRoot)

function Write-Step([string]$Message) {
    Write-Host "[MtaaConnect Release] $Message" -ForegroundColor Cyan
}

Write-Step 'Checking GitHub CLI availability...'
$gh = Get-Command gh -ErrorAction SilentlyContinue
if (-not $gh) { throw 'GitHub CLI (gh) is not installed. Install it, then run gh auth login.' }

Write-Step 'Checking GitHub CLI authentication...'
gh auth status
if ($LASTEXITCODE -ne 0) { throw 'GitHub CLI is not authenticated. Run: gh auth login' }

Write-Step 'Building split Android APKs...'
& (Join-Path $PSScriptRoot 'build-android.ps1') -SkipAnalysis:$SkipAnalysis -Owner $Owner -Repository $Repository
if ($LASTEXITCODE -ne 0) { throw 'Android build failed.' }

Write-Step 'Generating release manifest...'
$manifestItem = & (Join-Path $PSScriptRoot 'generate-release-manifest.ps1') `
    -Version $Version `
    -BuildNumber $BuildNumber `
    -Owner $Owner `
    -Repository $Repository `
    -MinimumVersion $MinimumVersion `
    -MinimumBuildNumber $MinimumBuildNumber `
    -ReleaseNotes $ReleaseNotes
if (-not $manifestItem) { throw 'Release manifest generation failed.' }

$apkDirectory = Join-Path $PWD 'build\app\outputs\flutter-apk'
$files = @(
    (Get-ChildItem $apkDirectory -Filter 'app-arm64-v8a-release.apk' -File -ErrorAction SilentlyContinue),
    (Get-ChildItem $apkDirectory -Filter 'app-armeabi-v7a-release.apk' -File -ErrorAction SilentlyContinue),
    (Get-ChildItem $apkDirectory -Filter 'app-x86_64-release.apk' -File -ErrorAction SilentlyContinue)
) | Where-Object { $_ }

if ($files.Count -eq 0) { throw 'No recognized APK assets were found.' }

$tag = 'v' + $Version
$notesFile = Join-Path $env:TEMP ('mtaaconnect-' + $Version + '-release-notes.md')
Set-Content -LiteralPath $notesFile -Value $ReleaseNotes -Encoding UTF8

Write-Step "Publishing GitHub Release $tag..."
$releaseExists = $true
gh release view $tag --repo "$Owner/$Repository" *> $null
if ($LASTEXITCODE -ne 0) { $releaseExists = $false }

if ($releaseExists) {
    gh release edit $tag --repo "$Owner/$Repository" --title "MtaaConnect $Version" --notes-file $notesFile
    if ($LASTEXITCODE -ne 0) { throw 'Could not update the existing GitHub Release.' }
    gh release upload $tag --repo "$Owner/$Repository" --clobber @($files.FullName) $manifestItem.FullName
} else {
    $arguments = @('release', 'create', $tag, '--repo', "$Owner/$Repository", '--title', "MtaaConnect $Version", '--notes-file', $notesFile)
    foreach ($file in $files) { $arguments += $file.FullName }
    $arguments += $manifestItem.FullName
    & gh @arguments
}
if ($LASTEXITCODE -ne 0) { throw 'GitHub Release publishing failed.' }

Write-Step 'Publishing latest.json to the release repository...'
$sha = $null
$existing = gh api "repos/$Owner/$Repository/contents/latest.json" --method GET 2>$null
if ($LASTEXITCODE -eq 0 -and $existing) {
    $existingObject = $existing | ConvertFrom-Json
    $sha = $existingObject.sha
}

$manifestBytes = [System.IO.File]::ReadAllBytes($manifestItem.FullName)
$manifestBase64 = [Convert]::ToBase64String($manifestBytes)
$apiArguments = @(
    'api', "repos/$Owner/$Repository/contents/latest.json",
    '--method', 'PUT',
    '-f', 'message=MtaaConnect release manifest $Version',
    '-f', "content=$manifestBase64"
)
if ($sha) { $apiArguments += @('-f', "sha=$sha") }
& gh @apiArguments
if ($LASTEXITCODE -ne 0) { throw 'Could not publish latest.json to GitHub.' }

Write-Host "" 
Write-Host "Success: MtaaConnect $Version (build $BuildNumber) published." -ForegroundColor Green
Write-Host "Release: https://github.com/$Owner/$Repository/releases/tag/$tag" -ForegroundColor Green
Write-Host "Manifest: https://raw.githubusercontent.com/$Owner/$Repository/main/latest.json" -ForegroundColor Green
