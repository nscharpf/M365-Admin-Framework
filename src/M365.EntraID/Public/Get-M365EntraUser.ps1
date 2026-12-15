function Get-M365EntraUser {
    [CmdletBinding()]
    param(
        [string]$UserId,
        [switch]$All
    )

    if ($UserId) {
        Get-MgUser -UserId $UserId -ErrorAction Stop
    }
    elseif ($All) {
        Get-MgUser -All -ErrorAction Stop
    }
    else {
        Get-MgUser -Top 100 -ErrorAction Stop
    }
}
