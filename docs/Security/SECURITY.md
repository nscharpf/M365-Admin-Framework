# Security baseline

- Least privilege: grant only the exact delegated scopes or application permissions required.
- Do not use Global Administrator as an automation identity.
- Never store client secrets, private keys, access tokens, or production tenant data in Git.
- Prefer managed identity in Azure and certificate-based app-only auth for supported local unattended scenarios.
- Use delegated interactive auth for human-operated local tasks.
- Validate tenant context before sensitive operations.
- Log operation metadata, not tokens or secret material.
- Write operations must use `SupportsShouldProcess` and explicit confirmation.
- Keep initial releases read-oriented; add writes only with tests and approval controls.
- Protect `main`, require pull requests, and restrict release/deployment environments.
- Pin GitHub Actions to reviewed commit SHAs before production use.
