# PowerShell and automation scripts

Project-specific scripts live with their labs. This directory is reserved for shared automation tools.

## Available scripts

| Script | Purpose |
| --- | --- |
| [Install.ps1](../labs/7zip-msi-packaging/Install.ps1) | Silent MSI installation |
| [Detection.ps1](../labs/7zip-msi-packaging/Detection.ps1) | Application version detection |
| [Uninstall.ps1](../labs/7zip-msi-packaging/Uninstall.ps1) | Silent MSI removal |
| [Install-MST.ps1](../labs/7zip-mst-customization/Install-MST.ps1) | Silent MSI installation with transform |
| [Detection-MST.ps1](../labs/7zip-mst-customization/Detection-MST.ps1) | Version and customized registry property detection |

See the [MST validation lab](../labs/7zip-mst-customization/README.md) and the [7-Zip lab](../labs/7zip-msi-packaging/README.md) for observed validation and limitations. Exact revision-to-test matching has not been independently verified. Shared scripts will be added when written and reviewed.

## Script standards

- Include a clear purpose, prerequisites, usage examples, and expected behavior.
- Default to read-only diagnostics whenever possible.
- For changes, document scope, risks, safe test environment, and rollback.
- Use parameters and meaningful error handling.
- Never embed passwords, tokens, tenant identifiers, or company-specific data.
- Record the PowerShell version and test results in the related lab README.
