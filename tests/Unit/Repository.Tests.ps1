Describe 'Repository structure' {
    It 'contains the workload modules' {
        $root = Resolve-Path (Join-Path $PSScriptRoot '../..')
        Test-Path (Join-Path $root 'src/M365.EntraID/M365.EntraID.psd1') | Should -BeTrue
        Test-Path (Join-Path $root 'src/M365.Intune/M365.Intune.psd1') | Should -BeTrue
    }
}
