# ==============================================================================
# Harmonix Music - Windows Installer Script
# One-line execution: irm https://raw.githubusercontent.com/NandiVardhan2007/Harmonix-Releases/main/install.ps1 | iex
# ==============================================================================

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

Write-Host ""
Write-Host "  ================================================================" -ForegroundColor Cyan
Write-Host "                      HARMONIX FOR WINDOWS                       " -ForegroundColor White
Write-Host "       HD Music Streaming * Synced Lyrics * Cross-Device Sync     " -ForegroundColor DarkCyan
Write-Host "  ================================================================" -ForegroundColor Cyan
Write-Host ""

# Ensure running on Windows
if ($env:OS -ne "Windows_NT") {
    Write-Error "Harmonix desktop installer is currently supported only on Windows."
    exit 1
}

# 1. Fetch Latest Release Information from Public Releases Mirror
$RepoPrimary = "NandiVardhan2007/Harmonix-Releases"
$RepoFallback = "NandiVardhan2007/Harmonix"
$ApiUrl = "https://api.github.com/repos/$RepoPrimary/releases/latest"

Write-Host "  [1/3] Checking latest release from $RepoPrimary..." -ForegroundColor Yellow

$release = $null
$version = "latest"
$downloadUrl = "https://github.com/$RepoPrimary/releases/latest/download/Harmonix-Setup.exe"
$fileName = "Harmonix-Setup.exe"
$expectedSize = $null
$checksumUrl = $null

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor [Net.SecurityProtocolType]::Tls13
    $headers = @{ "User-Agent" = "Harmonix-PowerShell-Installer" }
    $response = Invoke-RestMethod -Uri $ApiUrl -Headers $headers -Method Get -TimeoutSec 15
    $release = $response
} catch {
    Write-Host "        Primary release API unavailable, checking direct CDN channel..." -ForegroundColor DarkGray
}

if ($release) {
    $version = $release.tag_name
    Write-Host "        Latest version detected: $version" -ForegroundColor Green

    $installerAsset = $release.assets | Where-Object {
        $_.name -match '^Harmonix[-_ ]Setup.*\.exe$' -or ($_.name -like "*.exe" -and $_.name -like "*Setup*")
    } | Select-Object -First 1

    if (-not $installerAsset) {
        $installerAsset = $release.assets | Where-Object { $_.name -like "*.exe" } | Select-Object -First 1
    }

    if ($installerAsset) {
        if ($installerAsset.browser_download_url -match '^https://(github\.com|objects\.githubusercontent\.com|release-assets\.githubusercontent\.com)/') {
            $downloadUrl = $installerAsset.browser_download_url
        }
        $fileName = $installerAsset.name
        $expectedSize = $installerAsset.size
    }

    $checksumAsset = $release.assets | Where-Object { $_.name -eq "SHA256SUMS.txt" } | Select-Object -First 1
    if ($checksumAsset -and $checksumAsset.browser_download_url -match '^https://(github\.com|objects\.githubusercontent\.com|release-assets\.githubusercontent\.com)/') {
        $checksumUrl = $checksumAsset.browser_download_url
    }
} else {
    Write-Host "        Using latest release direct channel" -ForegroundColor Green
    $checksumUrl = "https://github.com/$RepoPrimary/releases/latest/download/SHA256SUMS.txt"
}

$workDir = Join-Path ([System.IO.Path]::GetTempPath()) ("harmonix-install-" + [System.Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $workDir -Force | Out-Null
$targetPath = Join-Path $workDir "Harmonix-Setup.exe"

$sizeLabel = if ($expectedSize) { " ($([math]::Round($expectedSize / 1MB, 1)) MB)" } else { "" }
Write-Host "  [2/3] Downloading $fileName$sizeLabel..." -ForegroundColor Yellow

# Remove older or corrupted cached installer if present
if (Test-Path $targetPath) {
    Remove-Item $targetPath -Force -ErrorAction SilentlyContinue
}

$downloadSuccess = $false
$curlCmd = Get-Command "curl.exe" -ErrorAction SilentlyContinue

if ($curlCmd) {
    try {
        & $curlCmd.Source -fL --retry 3 --retry-delay 2 --progress-bar -o $targetPath $downloadUrl
        if ($LASTEXITCODE -eq 0 -and (Test-Path $targetPath)) {
            $downloadSuccess = $true
        }
    } catch {
        Write-Host "        curl download failed, falling back to .NET web client..." -ForegroundColor DarkGray
    }
}

if (-not $downloadSuccess) {
    try {
        $webClient = New-Object System.Net.WebClient
        $webClient.Headers.Add("User-Agent", "Harmonix-PowerShell-Installer")
        $webClient.DownloadFile($downloadUrl, $targetPath)
        $webClient.Dispose()
        $downloadSuccess = $true
    } catch {
        try {
            Invoke-WebRequest -Uri $downloadUrl -OutFile $targetPath -UseBasicParsing -TimeoutSec 300
            $downloadSuccess = $true
        } catch {
            Write-Error "Download failed: $($_.Exception.Message)"
            exit 1
        }
    }
}

# Integrity Gate: Verify file exists and matches size
if (-not (Test-Path $targetPath)) {
    Write-Error "Installer file was not created. Please check your internet connection and try again."
    exit 1
}

$downloadedFile = Get-Item $targetPath -ErrorAction Stop
if ($expectedSize -and $downloadedFile.Length -lt ($expectedSize * 0.95)) {
    Remove-Item $targetPath -Force -ErrorAction SilentlyContinue
    Write-Error "Installer integrity check failed: downloaded $($downloadedFile.Length) bytes, expected $expectedSize bytes. Incomplete download removed. Please run the command again."
    exit 1
}

if ($checksumUrl) {
    try {
        $checksumPath = Join-Path $workDir "SHA256SUMS.txt"
        Invoke-WebRequest -Uri $checksumUrl -OutFile $checksumPath -UseBasicParsing -TimeoutSec 15
        $matchLine = Get-Content $checksumPath | Where-Object { $_ -match "(?i)\b([0-9a-f]{64})\s+\*?$([regex]::Escape($fileName))$" } | Select-Object -First 1
        if ($matchLine -and $matchLine -match '^([0-9a-fA-F]{64})') {
            $expectedHash = $Matches[1].ToLowerInvariant()
            $actualHash = (Get-FileHash -Path $targetPath -Algorithm SHA256).Hash.ToLowerInvariant()
            if ($actualHash -ne $expectedHash) {
                Remove-Item $targetPath -Force -ErrorAction SilentlyContinue
                Write-Error "Installer SHA-256 verification failed (expected $expectedHash, got $actualHash)."
                exit 1
            }
            Write-Host "        SHA-256 checksum verified." -ForegroundColor Green
        }
    } catch {
        Write-Host "        SHA256SUMS check skipped ($($_.Exception.Message))." -ForegroundColor DarkGray
    }
}

Write-Host "        Download completed successfully ($([math]::Round($downloadedFile.Length / 1MB, 1)) MB)." -ForegroundColor Green

# 4. Launch Installer
Write-Host "  [3/3] Launching Harmonix Setup..." -ForegroundColor Yellow
try {
    Start-Process -FilePath $targetPath
    Write-Host ""
    Write-Host "  Setup has launched. Follow the on-screen installer to complete installation." -ForegroundColor Cyan
    Write-Host "  Enjoy listening with Harmonix!" -ForegroundColor Green
    Write-Host ""
} catch {
    Write-Error "Failed to start the installer process: $($_.Exception.Message)"
    exit 1
}
