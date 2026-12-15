Set-StrictMode -Version Latest
. (Join-Path $PSScriptRoot 'Public/Get-M365EntraUser.ps1')
. (Join-Path $PSScriptRoot 'Public/Get-M365EntraGroup.ps1')
Export-ModuleMember -Function 'Get-M365EntraUser', 'Get-M365EntraGroup'
