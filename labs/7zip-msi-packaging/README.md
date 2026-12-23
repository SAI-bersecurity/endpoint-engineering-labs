# 7-Zip MSI application packaging

**Status:** Local functional validation completed — 6/6 scenarios passed on December 21, 2026.

## Objective

Build a reusable Windows x64 application package with silent installation, removal, version detection, verbose MSI logging and lifecycle testing using PowerShell.

## Environment

Personal Windows lab; elevated Windows PowerShell; 7-Zip 26.06 x64 MSI. Download the matching installer from [7-Zip](https://www.7-zip.org/download.html). Vendor binaries and raw logs are not included.

## Implementation

Create `C:\PackagingLab\7Zip\Source` and `Logs` directories. Save the installer as `Source\7Zip.msi`.

- Install.ps1: validates the installer path, uses msiexec /i /qn /norestart /L*v, waits for completion and returns the MSI exit code.
- Detection.ps1: checks C:\Program Files\7-Zip\7z.exe and compares its product version with 26.06.
- Uninstall.ps1: uses msiexec /x with the MSI product code, silent switches and verbose logging.

Run each script in elevated PowerShell using `powershell.exe -NoProfile -File <script-path>`, then inspect `$LASTEXITCODE`.

## Observed QA results

| ID | Scenario | Expected exit code | Actual | Result |
|---|---|---:|---:|---|
| TC001 | Detection before installation | 1 | 1 | Pass |
| TC002 | Clean silent installation | 0 | 0 | Pass |
| TC003 | Detection after installation | 0 | 0 | Pass |
| TC004 | Silent uninstallation | 0 | 0 | Pass |
| TC005 | Detection after removal | 1 | 1 | Pass |
| TC006 | Repeated uninstallation | 0 | 0 | Pass |

Detection output: `7-Zip 26.6 detected.` (PowerShell version normalization). Registry display version: 26.06.00.0. MSI installation log returned 0. Final application state: absent.

## Troubleshooting

| Symptom | Diagnosis and resolution |
|---|---|
| Installer could not be opened | File was named 7Zip.msi.msi; corrected with Rename-Item and verified with Test-Path. |
| Detection returned 0 without output | Get-Content showed an empty script; saved the version-check logic and retested. |
| MSI removal returned 1605 | Retrieved the exact product code from the registry and explicitly quoted it in the removal command; MSI returned 0 and Test-Path returned False. Original cause was not conclusively isolated. |

The initial uninstall script treated 1605 as success without independent validation. A revised script was proposed to validate removal and handle missing registration. The final screenshot confirms six functional outcomes but does not establish that the revised script was the version executed.

## Limitations and next steps

This is a local learning lab, not a production deployment. Intune, SCCM, upgrades, SYSTEM-context execution and restart-required cases have not been tested. Exact local script files and raw evidence were not uploaded; results above are transcribed from the observed console screenshots. Continuation: [Orca and MST customization](../7zip-mst-customization/README.md).
