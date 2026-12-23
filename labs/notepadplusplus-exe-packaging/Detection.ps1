$AppPath = "C:\Program Files\Notepad++\notepad++.exe"
$RequiredVersion = [version]"8.9.9.1"

if (Test-Path $AppPath) {
    try {
        $InstalledVersion = [version](Get-Item $AppPath).VersionInfo.ProductVersion

        if ($InstalledVersion -ge $RequiredVersion) {
            Write-Output "Notepad++ $InstalledVersion detected."
            exit 0
        }
    }
    catch {
        exit 1
    }
}

exit 1