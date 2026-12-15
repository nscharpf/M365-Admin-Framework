@{
    RootModule = 'M365.Intune.psm1'
    ModuleVersion = '0.1.0'
    GUID = 'e0f1b654-7089-4c23-bf45-456789012cde'
    Author = 'M365 Admin Framework'
    Description = 'Microsoft Intune workload module.'
    PowerShellVersion = '7.6'
    CompatiblePSEditions = @('Core')
    RequiredModules = @(
        @{ ModuleName = 'M365.Core'; ModuleVersion = '0.1.0' }
        'Microsoft.Graph.DeviceManagement'
    )
    FunctionsToExport = @('Get-M365IntuneDevice')
    CmdletsToExport = @()
    VariablesToExport = @()
    AliasesToExport = @()
}
