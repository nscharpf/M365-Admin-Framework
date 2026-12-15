function Get-M365EntraGroup {
    [CmdletBinding()]
    param(
        [string]$GroupId,
        [switch]$All
    )

    if ($GroupId) {
        Get-MgGroup -GroupId $GroupId -ErrorAction Stop
    }
    elseif ($All) {
        Get-MgGroup -All -ErrorAction Stop
    }
    else {
        Get-MgGroup -Top 100 -ErrorAction Stop
    }
}
