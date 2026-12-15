Describe 'M365.Core module metadata' {
    It 'has a valid module manifest' {
        $manifestPath = Join-Path $PSScriptRoot '../../src/M365.Core/M365.Core.psd1'
        { Test-ModuleManifest -Path $manifestPath } | Should -Not -Throw
    }

    It 'exports the expected public functions' {
        $manifestPath = Join-Path $PSScriptRoot '../../src/M365.Core/M365.Core.psd1'
        $manifest = Import-PowerShellDataFile -Path $manifestPath
        $manifest.FunctionsToExport | Should -Contain 'Connect-M365'
        $manifest.FunctionsToExport | Should -Contain 'Invoke-M365GraphRequest'
    }
}
