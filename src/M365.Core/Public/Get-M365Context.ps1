function Get-M365Context {
    [CmdletBinding()]
    param()

    $context = Get-MgContext
    if (-not $context) {
        Write-M365LogInternal -Level Warning -Message 'No active Microsoft Graph context.'
        return $null
    }

    [pscustomobject]@{
        TenantId       = $context.TenantId
        ClientId       = $context.ClientId
        AuthType       = $context.AuthType
        Account        = $context.Account
        AppName        = $context.AppName
        Scopes         = @($context.Scopes)
        ContextScope   = $context.ContextScope
        Environment    = $context.Environment
    }
}
