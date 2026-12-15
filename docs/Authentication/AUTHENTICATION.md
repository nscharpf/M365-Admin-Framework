# Authentication

`Connect-M365` centralizes connection setup.

## Interactive

For local human-operated administration. Uses delegated scopes. The initial starter accepts the Microsoft Graph public client behavior exposed by the Graph Authentication module. A dedicated first-party app registration can be introduced when tenant policy requires it.

## Managed identity

For Azure resources with an assigned managed identity. The identity must be granted the required Microsoft Graph application permissions and admin consent. `-TenantId` is not required by the standard managed identity connection path.

## Certificate

For supported unattended local execution. The certificate must be installed securely and its public key associated with the Entra application. The private key must never be committed to Git.

## Permission model

Delegated scopes and application permissions are different permission models. Do not infer app permissions from the delegated scope catalogue. Keep a per-command permission map and review the exact Graph API permission requirements.
