# 7-Zip MSI customization with Orca and MST

**Status:** Local functional validation completed on December 22, 2026 — 11/11 documented checks passed.

## Objective

Customize an existing vendor MSI using an external Windows Installer transform, automate the silent installation with PowerShell, and distinguish the customized package from the original installation through registry-backed detection.

Previous lab: [7-Zip MSI application packaging](../7zip-msi-packaging/README.md).

## Environment

- Personal Windows test computer; elevated Windows PowerShell (exact PowerShell/OS build not recorded).
- 7-Zip 26.06 x64 MSI (registry display version 26.06.00.0).
- Microsoft Orca, installed through the Windows SDK MSI tools.
- ProductCode: `{23170F69-40C1-2702-2606-000001000000}`.

## Package design

```text
Original vendor MSI + Orca-generated MST
               |
       PowerShell + msiexec
               |
   Silent per-machine installation
               |
   Executable + registry + log validation
```

| MSI property | Original | Transform |
| --- | --- | --- |
| ALLUSERS | 2 (context determined by Windows Installer) | 1 (per-machine) |
| ARPHELPLINK | http://www.7-zip.org/support.html | https://www.7-zip.org/support.html |

The support-link change is a deliberately harmless, observable lab customization. The transform retains the product code. No application binaries or license terms are changed.

## Reproduce locally

1. Download the matching x64 MSI from [7-Zip](https://www.7-zip.org/download.html) and save it as `Source\7Zip.msi` beside the scripts' directory structure. Create the `Source` folder if needed.
2. Install Orca using [Microsoft's installation instructions](https://learn.microsoft.com/windows/win32/msi/orca-exe). Open the MSI and inspect the Property, File, Component, Directory, Registry, Upgrade and sequence tables.
3. Select **Transform > New Transform**, change the two existing values above, then **Transform > Generate Transform**. Save as `Source\7Zip.mst`. Close Orca without saving over the vendor MSI.
4. Ensure the same version of 7-Zip is absent on the disposable/personal lab machine before installing. Use a clean test system, not a production endpoint.
5. Place both lab scripts beside the `Source` folder. The local structure used in this exercise was:

```text
C:\PackagingLab\7Zip\
  Install-MST.ps1
  Detection-MST.ps1
  Source\
    7Zip.msi
    7Zip.mst
  Logs\
    Install-MST.log
    Uninstall-MST.log
```

6. Run in elevated 64-bit Windows PowerShell from the lab directory:

```powershell
powershell.exe -NoProfile -File .\Install-MST.ps1
$LASTEXITCODE
powershell.exe -NoProfile -File .\Detection-MST.ps1
$LASTEXITCODE
```

The install wrapper waits for msiexec, writes a verbose log, and returns its exit code. The detection script checks the executable, its version, and the exact x64 product registration's HelpLink. Expected results for this specific customized release are exit 0 with output when detected, and exit 1 otherwise.

7. Validate the registered support link and installer log. See [validation evidence](Validation.md) for commands and observed results.
8. Remove the lab package using the exact product code:

```powershell
$p = Start-Process msiexec.exe -ArgumentList '/x "{23170F69-40C1-2702-2606-000001000000}" /qn /norestart /L*v "C:\PackagingLab\7Zip\Logs\Uninstall-MST.log"' -Wait -PassThru
$p.ExitCode
Test-Path "C:\Program Files\7-Zip\7z.exe"
```

9. Repeat detection after removal, then use the [original MSI install script](../7zip-msi-packaging/Install.ps1) with no transform as a negative-control installation. Customized detection should return 1 even when the uncustomized application is present.

## Evidence and limitations

- All 11 checks are documented from user-observed Windows screenshots, not from CI or cloud testing.
- The two PowerShell scripts are reproduced from the instructions used during the lab; exact local source bytes, installer hashes, MST binary contents and raw logs were not independently retrieved. No before/after MSI hash comparison was performed.
- The detection script is specific to this release/product code and one customized property; it does not prove that every possible customization is present or that the transform is the only way to apply the property.
- Negative tests cover an absent app and the uncustomized same-version installation. Other versions, malformed version strings, missing MSI/MST inputs, reboot-required cases, Intune/SCCM, SYSTEM context, and secure transform caching have not been tested. The observed log reported unsecured transforms. Retain matching source files and validate transform security/caching before enterprise deployment.
- The final observed state is original 7-Zip installed (customized detection exit 1). Vendor MSI, binary MST, raw logs and personal screenshots are excluded. Recreate the transform as above.
- Next exercise: [EXE silent installation packaging](../notepadplusplus-exe-packaging/README.md).

## References

- [Orca](https://learn.microsoft.com/windows/win32/msi/orca-exe)
- [TRANSFORMS property](https://learn.microsoft.com/windows/win32/msi/transforms)
- [ALLUSERS property](https://learn.microsoft.com/windows/win32/msi/allusers)
- [Windows Installer uninstall registry values](https://learn.microsoft.com/windows/win32/msi/uninstall-registry-key)
