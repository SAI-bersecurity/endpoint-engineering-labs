# Notepad++ EXE application packaging

**Status:** December 23, 2026 — local validation completed; 8/8 scripted scenarios passed, following successful manual installation and removal.

## Objective

Package a vendor EXE for silent Windows installation and removal without relying on MSI product codes. Verify the installer with a pinned SHA256 digest, discover vendor-specific parameters, automate the application lifecycle using PowerShell, and test both success and failure conditions.

Previous labs: [MSI packaging](../7zip-msi-packaging/README.md) and [Orca/MST customization](../7zip-mst-customization/README.md).

## Environment and source

- Personal Windows x64 test computer; elevated Windows PowerShell (exact PowerShell and OS build not recorded).
- Application: Notepad++ 8.9.9.1, x64 EXE, NSIS installer.
- Source: [official v8.9.9.1 release](https://github.com/notepad-plus-plus/notepad-plus-plus/releases/tag/v8.9.9.1).
- Installer filename: `npp.8.9.9.1.Installer.x64.exe`.
- SHA256 (matched locally to vendor release): `CE3267F5C4E7E42F847E00F4B20234DA6150647203033CDDE34A69593EFC3152`.

## Installer parameters and detection

| Operation | Implementation |
| --- | --- |
| Install | Vendor EXE with uppercase /S |
| Uninstall | C:\Program Files\Notepad++\uninstall.exe /S |
| Executable | C:\Program Files\Notepad++\notepad++.exe |
| Detection | Installed executable product version >= 8.9.9.1 |
| Registry registration | HKLM uninstall entries; DisplayName = Notepad++ (64-bit x64) |
| Logging | PowerShell wrapper writes timestamped Install.log and Uninstall.log |
| Exit codes | 0 success; 1 validation/exception failure (detection: 1 not detected); other vendor exit codes passed through |

The silent removal command was confirmed in the observed `QuietUninstallString` registry value, rather than assumed. The logs record wrapper events; they are not MSI-style verbose installer logs.

## Reproduce the lab

Use a clean personal/disposable Windows x64 test computer. Do not run against existing work or production installations. Save any open Notepad++ documents and close the app before removal.

```text
C:\PackagingLab\NotepadPlusPlus\
  Install.ps1
  Detection.ps1
  Uninstall.ps1
  Source\
    npp.8.9.9.1.Installer.x64.exe
  Logs\
    Install.log
    Uninstall.log
```

1. Copy the scripts into the lab directory. Download the exact installer from the release above and save it in Source. The scripts create their Logs directory.
2. Verify installer integrity and confirm that standard x64/x86 executable paths are absent before beginning. On a clean test computer, install and remove manually first if reproducing the preliminary vendor-switch discovery exercise.
3. In elevated Windows PowerShell, set the working directory and run the following commands in order. Inspect the exit code after each operation.

```powershell
Set-Location "C:\PackagingLab\NotepadPlusPlus"

Get-FileHash ".\Source\npp.8.9.9.1.Installer.x64.exe" -Algorithm SHA256

powershell.exe -NoProfile -File .\Install.ps1
$LASTEXITCODE
powershell.exe -NoProfile -File .\Detection.ps1
$LASTEXITCODE
powershell.exe -NoProfile -File .\Install.ps1
$LASTEXITCODE
powershell.exe -NoProfile -File .\Uninstall.ps1
$LASTEXITCODE
powershell.exe -NoProfile -File .\Detection.ps1
$LASTEXITCODE
powershell.exe -NoProfile -File .\Uninstall.ps1
$LASTEXITCODE

Get-Content .\Logs\Install.log
Get-Content .\Logs\Uninstall.log
```

Expected exit codes in sequence: 0, 0, 0, 0, 1, 0. The repeat install checks the verified installer and existing version, then skips redundant installation; the repeat uninstall checks for absence and returns success.

4. For isolated negative tests, create a new test directory and copy the install wrapper into it. The placeholder is plain text, is not a runnable installer, and should be rejected before execution.

```powershell
$TestRoot = Join-Path $PWD ("NegativeTests-" + [guid]::NewGuid().ToString())
New-Item "$TestRoot\Source" -ItemType Directory -Force
Copy-Item ".\Install.ps1" "$TestRoot\Install.ps1"

powershell.exe -NoProfile -File "$TestRoot\Install.ps1"
$LASTEXITCODE

Set-Content "$TestRoot\Source\npp.8.9.9.1.Installer.x64.exe" "Hash verification test file"
powershell.exe -NoProfile -File "$TestRoot\Install.ps1"
$LASTEXITCODE
```

Both should return 1. This variation uses a uniquely named directory to avoid overwriting an existing test file; the observed lab used a fixed NegativeTests directory. Never modify the real source installer for this test.

## Results and limitations

See [Validation.md](Validation.md) for the eight observed scripted scenarios, preliminary checks and sanitized evidence. Final state: the application was absent.

- The scripts are reproduced from the instructions used during the lab; exact local source bytes were not independently retrieved. Validation was performed on the user's Windows computer, not by CI.
- The hash is pinned to this release and architecture. Update the filename, vendor digest, required version and relevant metadata together when preparing a new version. SHA256 match confirms consistency with the published digest; it is not a substitute for a trusted source, signature verification or malware scanning.
- The scripts target the observed default x64 path and registry display name. Custom paths, other architectures, per-user registrations, running-process failure, malformed version values, upgrades, restart handling and nonzero vendor exit codes were not tested. The install wrapper requires valid source files even on repeat executions.
- Intune/SCCM deployment, SYSTEM context, unattended restart scenarios and complete cleanup of user-specific settings were not tested.
- Vendor EXE, placeholder EXE, raw logs and screenshots are excluded from the public repository.

## References

- [Official Notepad++ release and SHA256 digests](https://github.com/notepad-plus-plus/notepad-plus-plus/releases/tag/v8.9.9.1)
- [Notepad++ installer command-line documentation](https://github.com/notepad-plus-plus/npp-usermanual/blob/master/content/docs/command-prompt.md#installer-options)
