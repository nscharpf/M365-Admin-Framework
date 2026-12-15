@{
    RootModule = 'M365.EntraID.psm1'
    ModuleVersion = '0.1.0'
    GUID = 'd9e0a543-6f78-4b12-ae34-345678901bcd'
    Author = 'M365 Admin Framework'
    Description = 'Microsoft Entra ID workload module.'
    PowerShellVersion = '7.6'
    CompatiblePSEditions = @('Core')
    RequiredModules = @(
        @{ ModuleName = 'M365.Core'; ModuleVersion = '0.1.0' }
        'Microsoft.Graph.Users'
        'Microsoft.Graph.Groups'
    )
    FunctionsToExport = @('Get-M365EntraUser', 'Get-M365EntraGroup')
    CmdletsToExport = @()
    VariablesToExport = @()
    AliasesToExport = @()
}
