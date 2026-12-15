# First run checklist

1. Create a private GitHub repository.
2. Push this starter project.
3. Replace `REPLACE-OWNER` in module metadata.
4. Install PowerShell 7.6+ and Git locally.
5. Run `Initialize-DevelopmentEnvironment.ps1`.
6. Resolve dependency versions; review compatibility and commit the lock file.
7. Install framework modules with `scripts/Install/Install-LocalModules.ps1`.
8. Create `config/tenant.local.json` from the example.
9. Create/approve the Entra application and delegated scopes for local testing.
10. Import `M365.Core` and test interactive connection.
11. Add an Azure managed identity only after local tests pass.
12. Run CI and fix all analyzer/test failures before merging.

Do not use production write permissions during bootstrap.
