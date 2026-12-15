@{
    # These are package names, not approved version pins.
    # Run Resolve-Dependencies.ps1 to resolve latest stable versions into dependency-lock.json.
    Modules = @(
        @{ Name = 'Microsoft.Graph.Authentication'; Repository = 'PSGallery'; Scope = 'Core' }
        @{ Name = 'Microsoft.Graph.Users'; Repository = 'PSGallery'; Scope = 'EntraID' }
        @{ Name = 'Microsoft.Graph.Groups'; Repository = 'PSGallery'; Scope = 'EntraID' }
        @{ Name = 'Microsoft.Graph.DeviceManagement'; Repository = 'PSGallery'; Scope = 'Intune' }
        @{ Name = 'Pester'; Repository = 'PSGallery'; Scope = 'Development' }
        @{ Name = 'PSScriptAnalyzer'; Repository = 'PSGallery'; Scope = 'Development' }
    )
}
