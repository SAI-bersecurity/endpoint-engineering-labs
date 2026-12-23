# Local validation results — Notepad++ EXE packaging

Date: December 23, 2026. Personal Windows x64 lab with elevated Windows PowerShell. Results transcribed from observed screenshots.

## Preliminary manual checks

- Source directory contained `npp.8.9.9.1.Installer.x64.exe` (7,048,536 bytes). An unrelated Windows SDK installer was initially present, then moved out.
- SHA256 matched vendor release: CE3267F5C4E7E42F847E00F4B20234DA6150647203033CDDE34A69593EFC3152.
- Both standard x64/x86 executable paths returned False before installation.
- Manual install with /S returned 0; executable path became present; ProductVersion and FileVersion were both 8.9.9.1.
- Registry DisplayName: Notepad++ (64-bit x64); DisplayVersion: 8.9.9.1.
- QuietUninstallString: `"C:\Program Files\Notepad++\uninstall.exe" /S`.
- Manual silent removal returned 0; executable check returned False; matching HKLM uninstall registry query produced no output.

## Scripted scenarios

| ID | Scenario | Expected | Observed | Result |
| --- | --- | --- | --- | --- |
| EXE-01 | Clean install using Install.ps1 | SHA256 pass, exit 0, correct version and timestamped log | Passed; 8.9.9.1; exit 0 | Pass |
| EXE-02 | Detection while installed | Exit 0 plus detection output | Notepad++ 8.9.9.1 detected.; exit 0 | Pass |
| EXE-03 | Repeat installation | Already installed; exit 0 without reinstall | Required version is already installed.; 0 | Pass |
| EXE-04 | Scripted silent uninstall | Uninstaller exit 0, executable and registry checks successful | Uninstallation successful.; 0 | Pass |
| EXE-05 | Detection after removal | Exit 1 | 1 | Pass |
| EXE-06 | Repeat uninstallation | Already absent; exit 0 | Application is already absent.; 0 | Pass |
| EXE-07 | Missing installer in isolated test directory | Error and exit 1 | ERROR: Installer not found.; 1 | Pass |
| EXE-08 | Incorrect hash from harmless placeholder | Error and exit 1 before execution | ERROR: Installer hash verification failed.; 1 | Pass |

**Total: 8/8 scripted scenarios passed.** Preliminary manual checks are separate from this count.

## Sanitized excerpts (transcribed)

```text
2026-12-23 18:13:32 - Starting Notepad++ installation.
2026-12-23 18:13:33 - SHA256 verification passed.
2026-12-23 18:13:40 - Installer exit code: 0
2026-12-23 18:13:40 - Installed version: 8.9.9.1
2026-12-23 18:13:40 - Installation successful.
0

Notepad++ 8.9.9.1 detected.
0

2026-12-23 18:18:21 - Starting Notepad++ installation.
2026-12-23 18:18:21 - SHA256 verification passed.
2026-12-23 18:18:21 - Required version is already installed.
0

2026-12-23 18:18:29 - Starting silent uninstallation.
2026-12-23 18:18:33 - Uninstaller exit code: 0
2026-12-23 18:18:33 - Uninstallation successful.
0

Detection after uninstall: 1

2026-12-23 18:18:46 - Application is already absent.
0

2026-12-23 18:20:00 - Starting Notepad++ installation.
2026-12-23 18:20:00 - ERROR: Installer not found.
1

2026-12-23 18:20:09 - Starting Notepad++ installation.
2026-12-23 18:20:09 - ERROR: Installer hash verification failed.
1
```

No installer was executed during the missing-file or hash-mismatch branch. The source installer was not modified; the placeholder was created in the separate NegativeTests folder. Final observed installation state: absent. No enterprise management-platform deployment was attempted.
