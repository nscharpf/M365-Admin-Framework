function Get-M365IntuneDevice {
    [CmdletBinding()]
    param(
        [string]$DeviceId,
        [switch]$All
    )

    if ($DeviceId) {
        Get-MgDeviceManagementManagedDevice -ManagedDeviceId $DeviceId -ErrorAction Stop
    }
    elseif ($All) {
        Get-MgDeviceManagementManagedDevice -All -ErrorAction Stop
    }
    else {
        Get-MgDeviceManagementManagedDevice -Top 100 -ErrorAction Stop
    }
}
