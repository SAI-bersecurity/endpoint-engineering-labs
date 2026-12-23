# Local validation results

Date: December 22, 2026. Environment: personal Windows lab, elevated Windows PowerShell, 7-Zip 26.06 x64.

The following observations are transcribed from the local console and Orca screenshots. Raw screenshots and machine-specific logs are not published.

| ID | Scenario | Expected | Observed | Result |
| --- | --- | --- | --- | --- |
| MST-01 | Initial application absence | File absent | Test-Path False | Pass |
| MST-02 | Manual silent installation with MST | Exit 0 | 0 | Pass |
| MST-03 | Application executable validation | File exists | Test-Path True | Pass |
| MST-04 | Registered product and customized help link | Correct product/version and HTTPS link | 7-Zip 26.06 (x64 edition), 26.06.00.0, https://www.7-zip.org/support.html | Pass |
| MST-05 | Installer log validation | Transform path, ALLUSERS=1, HTTPS ARPHELPLINK, unchanged ProductCode, successful completion | All observed | Pass |
| MST-06 | Silent removal of manually customized installation | Exit 0 and file absent | 0, False | Pass |
| MST-07 | PowerShell Install-MST.ps1 | Exit 0 | Installation successful; exit 0 | Pass |
| MST-08 | Detection-MST.ps1 with customized app | Detection message and exit 0 | Customized 7-Zip package detected.; 0 | Pass |
| MST-09 | Silent removal for negative test | Exit 0 | 0 | Pass |
| MST-10 | Detection after removal | Exit 1 | 1 | Pass |
| MST-11 | Original MSI install then customized detection | Installation exit 0; detection exit 1 | 0; 1 | Pass |

## Selected reproducible commands

```powershell
Test-Path "C:\Program Files\7-Zip\7z.exe"

Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*" |
    Where-Object { $_.DisplayName -like "*7-Zip*" } |
    Select-Object DisplayName, DisplayVersion, HelpLink

Select-String -Path "C:\PackagingLab\7Zip\Logs\Install-MST.log" `
    -Pattern "TRANSFORMS","ALLUSERS","ARPHELPLINK","MainEngineThread is returning"
```

## Sanitized evidence excerpts (transcribed)

```text
Manual installation exit code: 0
Test-Path: True
DisplayName: 7-Zip 26.06 (x64 edition)
DisplayVersion: 26.06.00.0
HelpLink: https://www.7-zip.org/support.html

Product Code before transforms: {23170F69-40C1-2702-2606-000001000000}
Product Code after transforms:  {23170F69-40C1-2702-2606-000001000000}
Property(S): ALLUSERS = 1
Property(S): ARPHELPLINK = https://www.7-zip.org/support.html
Property(S): TRANSFORMS = C:\PackagingLab\7Zip\Source\7Zip.mst
MainEngineThread is returning 0
Transforms are not secure.

Manual uninstallation exit code: 0
Test-Path: False

Starting customized 7-Zip installation...
Installation successful.
Exit Code: 0
Customized 7-Zip package detected.
Detection exit code: 0

Negative-test uninstall exit code: 0
Detection while absent: 1
Original MSI installation exit code: 0
Customized detection after original MSI installation: 1
```

The final observed state is the original application installed without the transform. Secure transform caching, enterprise assignments, and source integrity hashes remain untested.
