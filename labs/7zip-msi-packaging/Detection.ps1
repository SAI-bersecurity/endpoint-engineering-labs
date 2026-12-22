
$AppPath = "C:\Program Files\7-Zip\7z.exe"
$RequiredVersion = [version]"26.06"

if (Test-Path $AppPath) {
    $InstalledVersion = [version](
        Get-Item $AppPath
    ).VersionInfo.ProductVersion

    if ($InstalledVersion -ge $RequiredVersion) {
        Write-Output "7-Zip $InstalledVersion detected."
        exit 0
    }
}

exit 1
