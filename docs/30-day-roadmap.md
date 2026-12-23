# 30-Day Endpoint Engineering Roadmap

**Time:** 2 hours per day (40 minutes learning, 60 minutes lab, 20 minutes documentation).  
**Goal:** Build and document repeatable endpoint engineering skills, with emphasis on MD-102 and job-relevant automation.

Use a personal Windows computer or disposable VM. Intune, Entra premium capabilities, Configuration Manager, Windows 365, and cloud desktops may require suitable licensing, infrastructure or test-tenant access. Where access is unavailable, complete a documented walkthrough or architecture exercise and label it as **simulated**, not implemented. Never use an employer tenant as a personal lab.

## Daily plan

| Day | Focus | Hands-on exercise and evidence | Status |
| ---: | --- | --- | --- |
| 1 | Windows endpoint inventory | Capture OS, hardware, services and update status with safe PowerShell commands; redact output. | Planned |
| 2 | Windows troubleshooting | Build a triage runbook using event logs, Reliability Monitor and resource usage. | Planned |
| 3 | DNS, DHCP, VPN and Wi-Fi | Interpret synthetic network diagnostic results and build a fault-isolation decision tree. | Planned |
| 4 | Active Directory and GPO | Design OUs and a test GPO; verify results on a lab domain or document a walkthrough. | Planned |
| 5 | Entra ID and access | Compare join states, device groups, MFA and Conditional Access; design a test policy. | Planned |
| 6 | Intune architecture | Create a deployment and management architecture diagram and lab scope. | Planned |
| 7 | Enrollment and device groups | Plan enrollment restrictions, automatic enrollment, and dynamic groups; verify enrollment if available. | Planned |
| 8 | Compliance and access | Configure or draft a test compliance policy; evaluate compliant versus noncompliant cases. | Planned |
| 9 | Configuration profiles | Build a Settings Catalog baseline; document assignments and conflict troubleshooting. | Planned |
| 10 | Autopilot | Design provisioning profiles, device preparation and Enrollment Status Page; verify OOBE if accessible. | Planned |
| 11 | Windows update management | Plan pilot and production update rings, feature updates, Autopatch and monitoring. | Planned |
| 12 | Intune operations | Practice safe sync/diagnostics, RBAC, scope tags and cross-platform enrollment scenarios. | Planned |
| 13 | Configuration Manager | Map site roles, deployment collections, content distribution and client troubleshooting. | Planned |
| 14 | Co-management | Design workload transition from MECM to Intune; record decision criteria and rollback. | Planned |
| 15 | Application packaging | Create a lab MSI or Win32 package, silent install command and detection rule. | Local MSI, [MST](../labs/7zip-mst-customization/README.md), and [EXE](../labs/notepadplusplus-exe-packaging/README.md) labs validated; IntuneWin packaging and deployment planned |
| 16 | Intune application deployment | Create or document assignment, requirements, dependencies, uninstall and failure diagnosis. | Planned |
| 17 | PowerShell automation | Write and test a read-only Windows health/inventory script; capture sanitized test cases. | Planned |
| 18 | Remediation and Graph | Build detection/remediation scripts for a harmless test condition; study Graph authentication and least privilege. | Planned |
| 19 | Endpoint security baseline | Design a baseline for firewall, Defender and device protection; test where available. | Planned |
| 20 | BitLocker, LAPS and Hello | Document encryption/recovery, password rotation and sign-in policy workflows. No real recovery keys. | Planned |
| 21 | Defender for Endpoint | Design onboarding and a synthetic EDR alert triage workflow, including escalation. | Planned |
| 22 | Application protection | Compare managed and unmanaged app policies, mobile device enrollment and Conditional Access. | Planned |
| 23 | Endpoint Analytics | Review reliability, compliance reports, health, alerts, Intune Suite and Security Copilot concepts. | Planned |
| 24 | VDI architecture | Diagram persistent/nonpersistent desktops, brokering, gateways, network and profiles. | Planned |
| 25 | Azure Virtual Desktop | Map host pools, session hosts, workspaces, application groups and FSLogix; use a walkthrough unless a lab is available. | Planned |
| 26 | Citrix and Horizon | Compare session connection paths; create a troubleshooting runbook for a synthetic incident. | Planned |
| 27 | Windows 365 and collaboration | Design Cloud PC provisioning and perform a mock Microsoft 365/Teams connectivity triage. | Planned |
| 28 | MD-102 readiness | Compare completed evidence against the current official exam objectives; use the official practice assessment. | Planned |
| 29 | Capstone | Document a test endpoint from enrollment through policy, app deployment, security and troubleshooting; validate available steps. | Planned |
| 30 | Portfolio review | Review tests, sanitize evidence, close gaps, polish READMEs, and decide if further exam preparation is needed. | Planned |

## Completion criteria

A day is complete only after the lab has been attempted, its outcome documented, evidence sanitized, and limitations acknowledged. If a tenant or license is unavailable, mark the exercise as simulated or blocked as appropriate.

For certification readiness, compare actual performance with the [current MD-102 study guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/md-102) and practice assessment. Completing this schedule alone does not guarantee exam readiness.
