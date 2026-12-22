
# Application: 7-Zip
# Purpose: Silent MSI installation
# Author: Sai Akshith
# Version: 1.0

$ErrorActionPreference = "Stop"

$Installer = "$PSScriptRoot\Source\7Zip.msi"
$LogFolder = "$PSScriptRoot\Logs"
$LogFile = "$LogFolder\Install.log"

# Create log folder
New-Item -Path $LogFolder -ItemType Directory -Force | Out-Null

# Verify installer exists
if (-not (Test-Path $Installer)) {
    Write-Host "ERROR: Installer not found."
    exit 1
}

Write-Host "Starting 7-Zip installation..."

# Perform silent installation
$Process = Start-Process -FilePath "msiexec.exe" `
    -ArgumentList "/i `"$Installer`" /qn /norestart /L*v `"$LogFile`"" `
    -Wait -PassThru

# Check installation result
if ($Process.ExitCode -in @(0, 3010, 1641)) {
    Write-Host "Installation successful."
} else {
    Write-Host "Installation failed."
}

Write-Host "Exit Code: $($Process.ExitCode)"
Write-Host "Log File: $LogFile"

exit $Process.ExitCode
