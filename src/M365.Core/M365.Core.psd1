@{
    RootModule        = 'M365.Core.psm1'
    ModuleVersion     = '0.1.0'
    GUID              = 'b7c8f321-4e56-4f90-8c12-123456789abc'
    Author            = 'M365 Admin Framework'
    CompanyName       = 'Internal'
    Copyright         = '(c) 2026 M365 Admin Framework'
    Description       = 'Core infrastructure for the M365 Admin Framework.'
    PowerShellVersion = '7.6'
    CompatiblePSEditions = @('Core')
    RequiredModules   = @('Microsoft.Graph.Authentication')
    FunctionsToExport = @(
        'Connect-M365',
        'Disconnect-M365',
        'Get-M365Context',
        'Get-M365Configuration',
        'Invoke-M365GraphRequest',
        'Write-M365Log',
        'Test-M365Tenant'
    )
    CmdletsToExport   = @()
    VariablesToExport = @()
    AliasesToExport   = @()
    PrivateData       = @{
        PSData = @{
            Tags = @('Microsoft365', 'EntraID', 'Intune', 'PowerShell', 'Automation')
            ProjectUri = 'https://github.com/REPLACE-OWNER/M365-Admin-Framework'
        }
    }
}
