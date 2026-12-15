# Architecture overview

## Layers

- **Execution hosts:** local PowerShell 7.6+ and Azure Automation runtime.
- **Authentication:** centralized provider selection in `M365.Core`.
- **Core services:** configuration, logging, Graph HTTP wrapper, context, validation.
- **Workload modules:** Entra ID, Intune, Exchange, Teams, SharePoint, OneDrive, Defender, Purview, licensing.
- **External tools:** Maester, Microsoft365DSC, IntuneManagement, CLI for Microsoft 365.

## Dependency direction

Workload modules may depend on `M365.Core`; workload modules must not depend on each other. Cross-workload orchestration belongs in a future orchestration module or script layer.

## API strategy

Prefer Microsoft Graph v1.0. Beta calls must be isolated, documented, and clearly named. Some Microsoft 365 workloads require their own supported PowerShell modules or APIs; those belong behind workload-specific adapters.

## Execution parity

Business logic should be host-independent. Authentication and deployment are host-specific. Validate module availability and runtime compatibility separately for local and Azure execution.
