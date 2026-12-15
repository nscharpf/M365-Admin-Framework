# Azure Automation

Cloud runbooks should import the same versioned modules built and tested from `src`.

Before production deployment:
- Confirm the selected Azure Automation PowerShell runtime supports the module and its dependencies.
- Assign a managed identity.
- Grant only the required Microsoft Graph application permissions and admin consent.
- Import the exact tested module versions into the Automation Account runtime environment.
- Test runbooks in a non-production context.
- Avoid relying on local machine paths or user profiles.
