function Test-M365Tenant {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$ExpectedTenantId
    )

    $context = Get-MgContext
    if (-not $context) {
        throw 'No Microsoft Graph context is active.'
    }

    if ($context.TenantId -ne $ExpectedTenantId) {
        throw "Tenant mismatch. Expected '$ExpectedTenantId'; connected to '$($context.TenantId)'."
    }

    return $true
}
