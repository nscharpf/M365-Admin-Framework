function Connect-M365 {
    [CmdletBinding()]
    param(
        [Parameter()]
        [ValidateSet('Interactive', 'ManagedIdentity', 'Certificate')]
        [string]$AuthenticationMode = 'Interactive',

        [Parameter()]
        [string]$TenantId,

        [Parameter()]
        [string]$ClientId,

        [Parameter()]
        [string]$CertificateThumbprint,

        [Parameter()]
        [string[]]$Scopes = @('User.Read.All', 'Group.Read.All'),

        [Parameter()]
        [string]$ConfigurationPath
    )

    $configuration = Get-M365Configuration -Path $ConfigurationPath

    if (-not $TenantId) {
        $TenantId = [string]$configuration.TenantId
    }

    if ($TenantId -eq '00000000-0000-0000-0000-000000000000') {
        throw 'Replace the example TenantId in your local configuration before connecting.'
    }

    try {
        switch ($AuthenticationMode) {
            'Interactive' {
                if (-not $Scopes -or $Scopes.Count -eq 0) {
                    throw 'At least one delegated scope is required for interactive authentication.'
                }

                Connect-MgGraph -TenantId $TenantId -Scopes $Scopes -ContextScope Process -NoWelcome
            }

            'ManagedIdentity' {
                Connect-MgGraph -Identity -ContextScope Process -NoWelcome
            }

            'Certificate' {
                if (-not $ClientId) {
                    throw 'ClientId is required for certificate authentication.'
                }
                if (-not $CertificateThumbprint) {
                    throw 'CertificateThumbprint is required for certificate authentication.'
                }

                Connect-MgGraph -TenantId $TenantId -ClientId $ClientId `
                    -CertificateThumbprint $CertificateThumbprint `
                    -ContextScope Process -NoWelcome
            }
        }

        $context = Get-MgContext
        if (-not $context) {
            throw 'Microsoft Graph did not return an authenticated context.'
        }

        if ($context.TenantId -ne $TenantId) {
            Disconnect-MgGraph | Out-Null
            throw "Tenant validation failed. Expected '$TenantId'; connected to '$($context.TenantId)'."
        }

        Write-M365LogInternal -Level Information `
            -Message "Connected to Microsoft Graph using $AuthenticationMode authentication."

        return $context
    }
    catch {
        Write-M365LogInternal -Level Error -Message "Authentication failed: $($_.Exception.Message)"
        throw
    }
}
