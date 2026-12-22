
# Application: 7-Zip 26.06
# Purpose: Silent MSI uninstallation
# Author: Sai Akshith
# Version: 1.0

$ErrorActionPreference = "Stop"

$ProductCode = "{23170F69-40C1-2702-2606-000001000000}"
$LogFolder = "$PSScriptRoot\Logs"
$LogFile = "$LogFolder\Uninstall.log"

New-Item -Path $LogFolder -ItemType Directory -Force | Out-Null

Write-Host "Starting 7-Zip uninstallation..."

$Process = Start-Process -FilePath "msiexec.exe" `
    -ArgumentList "/x $ProductCode /qn /norestart /L*v `"$LogFile`"" `
    -Wait -PassThru

if ($Process.ExitCode -in @(0, 3010, 1641)) {
    Write-Host "Uninstallation successful."
} elseif ($Process.ExitCode -eq 1605) {
    Write-Host "Application is already absent."
    exit 0
} else {
    Write-Host "Uninstallation failed."
}

Write-Host "Exit Code: $($Process.ExitCode)"
Write-Host "Log File: $LogFile"

exit $Process.ExitCode
