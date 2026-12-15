function Get-M365ConfigurationInternal {
    [CmdletBinding()]
    param(
        [string]$Path
    )

    if (-not $Path) {
        $Path = Join-Path $PSScriptRoot '../../../config/tenant.local.json'
    }

    if (-not (Test-Path -LiteralPath $Path)) {
        $Path = Join-Path $PSScriptRoot '../../../config/tenant.example.json'
    }

    if (-not (Test-Path -LiteralPath $Path)) {
        throw "Configuration file not found: $Path"
    }

    $configuration = Get-Content -LiteralPath $Path -Raw |
        ConvertFrom-Json -AsHashtable

    if (-not $configuration.TenantId) {
        throw 'TenantId is missing from configuration.'
    }

    return $configuration
}
