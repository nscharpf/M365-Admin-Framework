# M365 Admin Framework

**Version:** 0.1.0  
**Status:** Bootstrap / Development  
**Runtime:** PowerShell 7.6 baseline  
**Tenant model:** Single-tenant  
**Execution:** Local workstation + Azure Automation  
**Repository:** Private GitHub repository

A modular PowerShell framework for Microsoft 365 administration. The first release focuses on safe read operations, centralized authentication, Graph request handling, configuration, logging, tests, and CI.

## Design principles

- Workload modules depend on `M365.Core`, never on each other.
- Microsoft Graph v1.0 is preferred; beta endpoints must be explicitly identified.
- Authentication is centralized.
- Read operations are the initial default. Write operations require explicit design, permission review, and `ShouldProcess`.
- No secrets, tokens, certificates, or production tenant data in Git.
- External projects are dependencies, references, or separately operated tools—not blindly copied into this repository.

## Repository layout

```text
src/                 PowerShell modules
config/              Non-secret configuration examples
external/            Dependency and upstream project inventory
scripts/             Bootstrap and maintenance scripts
tests/               Pester tests
automation/           Azure Automation entry points
docs/                 Architecture, security, and operations
.github/workflows/    CI and release workflows
```

## Prerequisites

- PowerShell 7.6 or later for the development baseline.
- Git.
- Access to a Microsoft Entra tenant for integration testing.
- Microsoft Graph application/delegated permissions appropriate to the operation.
- Pester 5 and PSScriptAnalyzer for development.

The exact PowerShell runtime available in Azure Automation must be validated before deployment. Keep cloud runbooks compatible with the selected runtime; do not assume local modules are automatically available in Azure Automation.

## Quick start

```powershell
# From the repository root
./scripts/Install/Initialize-DevelopmentEnvironment.ps1

# Resolve current stable dependency versions and create a lock file
./scripts/Install/Resolve-Dependencies.ps1

# Install exactly the versions in the lock file
./scripts/Install/Install-Dependencies.ps1

# Make framework modules available to PowerShell
./scripts/Install/Install-LocalModules.ps1

# Import the core module
Import-Module ./src/M365.Core/M365.Core.psd1 -Force

# Copy and edit the tenant configuration example
Copy-Item ./config/tenant.example.json ./config/tenant.local.json

# Interactive sign-in (requires a tenant ID)
Connect-M365 -AuthenticationMode Interactive -TenantId '<TENANT-ID>'

# Inspect current connection
Get-M365Context

# Disconnect
Disconnect-M365
```

`tenant.local.json` is ignored by Git. Never put secrets in configuration files.

## Authentication modes

```powershell
# Local delegated sign-in
Connect-M365 -AuthenticationMode Interactive -TenantId '<TENANT-ID>'

# Azure resource managed identity
Connect-M365 -AuthenticationMode ManagedIdentity

# App-only certificate authentication
Connect-M365 -AuthenticationMode Certificate `
  -TenantId '<TENANT-ID>' `
  -ClientId '<APPLICATION-CLIENT-ID>' `
  -CertificateThumbprint '<CERTIFICATE-THUMBPRINT>'
```

The initial implementation uses Microsoft Graph PowerShell Authentication. Interactive scopes and app-only application permissions are not interchangeable. Grant only the permissions required by the intended operations.

## Testing

```powershell
Invoke-ScriptAnalyzer -Path ./src -Recurse -Severity Error,Warning
Invoke-Pester ./tests -Output Detailed
```

Unit tests must not require a live tenant. Integration tests belong in a separately controlled test tenant and must be explicitly opted into.

## External project policy

See [external/README.md](external/README.md) and [docs/ThirdParty/UPSTREAMS.md](docs/ThirdParty/UPSTREAMS.md).

## Security

See [docs/Security/SECURITY.md](docs/Security/SECURITY.md). Report vulnerabilities privately to the repository maintainers; do not publish tenant identifiers, tokens, logs containing personal data, or certificate material in issues.

## Versioning

Semantic Versioning is used. Public functions are part of the module API. Breaking changes require a major version increment.
