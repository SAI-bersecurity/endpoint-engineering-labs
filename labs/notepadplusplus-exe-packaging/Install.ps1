# Application: Notepad++ 8.9.9.1 x64
# Purpose: Silent EXE installation
# Author: Sai Akshith
# Version: 1.0

$ErrorActionPreference = "Stop"

$Installer = "$PSScriptRoot\Source\npp.8.9.9.1.Installer.x64.exe"
$LogFolder = "$PSScriptRoot\Logs"
$LogFile = "$LogFolder\Install.log"
$AppPath = "C:\Program Files\Notepad++\notepad++.exe"

$RequiredVersion = [version]"8.9.9.1"
$ExpectedHash = "CE3267F5C4E7E42F847E00F4B20234DA6150647203033CDDE34A69593EFC3152"

New-Item -Path $LogFolder -ItemType Directory -Force | Out-Null

function Write-Log {
    param([string]$Message)

    $Entry = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') - $Message"
    Write-Host $Entry
    Add-Content -Path $LogFile -Value $Entry
}

try {
    Write-Log "Starting Notepad++ installation."

    if (-not (Test-Path $Installer)) {
        throw "Installer not found."
    }

    $ActualHash = (Get-FileHash $Installer -Algorithm SHA256).Hash

    if ($ActualHash -ne $ExpectedHash) {
        throw "Installer hash verification failed."
    }

    Write-Log "SHA256 verification passed."

    if (Test-Path $AppPath) {
        $CurrentVersion = [version](Get-Item $AppPath).VersionInfo.ProductVersion

        if ($CurrentVersion -ge $RequiredVersion) {
            Write-Log "Required version is already installed."
            exit 0
        }
    }

    $Process = Start-Process -FilePath $Installer `
        -ArgumentList "/S" `
        -Wait -PassThru

    Write-Log "Installer exit code: $($Process.ExitCode)"

    if ($Process.ExitCode -ne 0) {
        exit $Process.ExitCode
    }

    if (-not (Test-Path $AppPath)) {
        throw "Application executable not found after installation."
    }

    $InstalledVersion = [version](Get-Item $AppPath).VersionInfo.ProductVersion

    if ($InstalledVersion -lt $RequiredVersion) {
        throw "Installed version does not meet requirements."
    }

    Write-Log "Installed version: $InstalledVersion"
    Write-Log "Installation successful."

    exit 0
}
catch {
    Write-Log "ERROR: $($_.Exception.Message)"
    exit 1
}