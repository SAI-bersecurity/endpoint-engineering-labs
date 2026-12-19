
# Day 01 — EUC Foundations and Role Mapping

## Objective

Understand enterprise End-User Computing (EUC), endpoint
lifecycle management, virtual desktops, collaboration,
endpoint security and IT support responsibilities.

## EUC Concept Map

```mermaid
graph TD
    EUC[End-User Computing]
    EUC --> A[Physical Endpoints]
    EUC --> B[Endpoint Management]
    EUC --> C[Virtual Desktops]
    EUC --> D[Identity and Access]
    EUC --> E[Endpoint Security]
    EUC --> F[Collaboration]
    EUC --> G[Network Infrastructure]
    EUC --> H[IT Service Management]

    A --> A1[Windows and macOS]
    B --> B1[Intune, SCCM and Tanium]
    C --> C1[Citrix, Horizon and AVD]
    D --> D1[Active Directory, Entra ID and MFA]
    E --> E1[Defender, EDR and BitLocker]
    F --> F1[Teams, Google Workspace and Genesys]
    G --> G1[DNS, DHCP and VPN]
    H --> H1[ServiceNow and ITIL]
```

## Endpoint Lifecycle

```mermaid
graph LR
    A[Procurement] --> B[Provisioning]
    B --> C[Configuration]
    C --> D[Deployment]
    D --> E[Management]
    E --> F[Support]
    F --> G[Retirement]
```

## Service Desk vs EUC Engineering

| Service Desk | EUC Engineering |
|---|---|
| Incident troubleshooting | Enterprise endpoint management |
| Password resets | Identity and access configuration |
| Individual software installation | Automated application deployment |
| Device troubleshooting | Policy and configuration management |
| Ticket escalation | Root cause analysis and remediation |

## Technology Domains

- Endpoint Management: Intune, SCCM, Tanium
- Virtualization: Citrix, Horizon, Azure Virtual Desktop
- Identity: Active Directory, Entra ID
- Security: EDR, BitLocker, Defender
- Networking: DNS, DHCP, VPN
- Collaboration: Microsoft 365, Google Workspace
- Automation: PowerShell
- ITSM: ServiceNow

## Career Progression

- L1: Service Desk Analyst
- L2: Desktop Support / EUC Support Engineer
- L3: EUC / Endpoint Engineer
- L4: Senior EUC Engineer / Architect

## Key Takeaway

EUC engineering focuses on deploying, managing,
securing and maintaining enterprise endpoints at scale,
rather than only resolving individual user incidents.
