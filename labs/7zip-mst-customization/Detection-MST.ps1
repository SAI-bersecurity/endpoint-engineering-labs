$AppPath = "C:\Program Files\7-Zip\7z.exe"
$RequiredVersion = [version]"26.06"
$RequiredHelpLink = "https://www.7-zip.org/support.html"

$RegistryPath = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{23170F69-40C1-2702-2606-000001000000}"

if ((Test-Path $AppPath) -and (Test-Path $RegistryPath)) {

    $InstalledVersion = [version](Get-Item $AppPath).VersionInfo.ProductVersion
    $App = Get-ItemProperty $RegistryPath

    if (($InstalledVersion -ge $RequiredVersion) -and
        ($App.HelpLink -eq $RequiredHelpLink)) {

        Write-Output "Customized 7-Zip package detected."
        exit 0
    }
}

exit 1