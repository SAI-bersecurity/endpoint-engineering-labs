# Application: 7-Zip 26.06
# Purpose: Silent MSI installation with MST
# Author: Sai Akshith
# Version: 1.0

$ErrorActionPreference = "Stop"

$Installer = "$PSScriptRoot\Source\7Zip.msi"
$Transform = "$PSScriptRoot\Source\7Zip.mst"
$LogFolder = "$PSScriptRoot\Logs"
$LogFile = "$LogFolder\Install-MST.log"

New-Item -Path $LogFolder -ItemType Directory -Force | Out-Null

if (-not (Test-Path $Installer)) {
    Write-Host "ERROR: MSI installer not found."
    exit 1
}

if (-not (Test-Path $Transform)) {
    Write-Host "ERROR: MST transform not found."
    exit 1
}

Write-Host "Starting customized 7-Zip installation..."

$Arguments = "/i `"$Installer`" TRANSFORMS=`"$Transform`" /qn /norestart /L*v `"$LogFile`""

$Process = Start-Process -FilePath "msiexec.exe" `
    -ArgumentList $Arguments `
    -Wait -PassThru

if ($Process.ExitCode -in @(0, 3010, 1641)) {
    Write-Host "Installation successful."
} else {
    Write-Host "Installation failed."
}

Write-Host "Exit Code: $($Process.ExitCode)"
Write-Host "Log File: $LogFile"

exit $Process.ExitCode