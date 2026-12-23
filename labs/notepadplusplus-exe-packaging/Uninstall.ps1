# Application: Notepad++ x64
# Purpose: Silent EXE uninstallation
# Author: Sai Akshith

$ErrorActionPreference = "Stop"

$AppPath = "C:\Program Files\Notepad++\notepad++.exe"
$Uninstaller = "C:\Program Files\Notepad++\uninstall.exe"
$LogFolder = "$PSScriptRoot\Logs"
$LogFile = "$LogFolder\Uninstall.log"

New-Item -Path $LogFolder -ItemType Directory -Force | Out-Null

function Write-Log {
    param([string]$Message)

    $Entry = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') - $Message"
    Write-Host $Entry
    Add-Content -Path $LogFile -Value $Entry
}

function Get-AppRegistration {
    Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*" |
        Where-Object { $_.DisplayName -eq "Notepad++ (64-bit x64)" }
}

try {
    if ((-not (Test-Path $AppPath)) -and (-not (Get-AppRegistration))) {
        Write-Log "Application is already absent."
        exit 0
    }

    if (-not (Test-Path $Uninstaller)) {
        throw "Uninstaller not found."
    }

    if (Get-Process -Name "notepad++" -ErrorAction SilentlyContinue) {
        throw "Notepad++ is running. Close the application first."
    }

    Write-Log "Starting silent uninstallation."

    $Process = Start-Process -FilePath $Uninstaller `
        -ArgumentList "/S" `
        -Wait -PassThru

    Write-Log "Uninstaller exit code: $($Process.ExitCode)"

    if ($Process.ExitCode -ne 0) {
        exit $Process.ExitCode
    }

    if ((Test-Path $AppPath) -or (Get-AppRegistration)) {
        throw "Application removal validation failed."
    }

    Write-Log "Uninstallation successful."
    exit 0
}
catch {
    Write-Log "ERROR: $($_.Exception.Message)"
    exit 1
}