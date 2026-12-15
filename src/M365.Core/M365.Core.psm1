Set-StrictMode -Version Latest

$script:M365Configuration = $null
$script:M365LogPath = $null

. (Join-Path $PSScriptRoot 'Private/Write-M365LogInternal.ps1')
. (Join-Path $PSScriptRoot 'Private/Get-M365ConfigurationInternal.ps1')
. (Join-Path $PSScriptRoot 'Public/Write-M365Log.ps1')
. (Join-Path $PSScriptRoot 'Public/Get-M365Configuration.ps1')
. (Join-Path $PSScriptRoot 'Public/Test-M365Tenant.ps1')
. (Join-Path $PSScriptRoot 'Public/Connect-M365.ps1')
. (Join-Path $PSScriptRoot 'Public/Disconnect-M365.ps1')
. (Join-Path $PSScriptRoot 'Public/Get-M365Context.ps1')
. (Join-Path $PSScriptRoot 'Public/Invoke-M365GraphRequest.ps1')

Export-ModuleMember -Function @(
    'Connect-M365',
    'Disconnect-M365',
    'Get-M365Context',
    'Get-M365Configuration',
    'Invoke-M365GraphRequest',
    'Write-M365Log',
    'Test-M365Tenant'
)
