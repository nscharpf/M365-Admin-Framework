[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

if ($PSVersionTable.PSVersion -lt [version]'7.6') {
    throw "PowerShell 7.6 or later is required. Current version: $($PSVersionTable.PSVersion)"
}

$tools = @('Pester', 'PSScriptAnalyzer')
foreach ($tool in $tools) {
    if (-not (Get-Module -ListAvailable -Name $tool)) {
        Install-Module -Name $tool -Scope CurrentUser -Repository PSGallery -Force
    }
}

Write-Host 'Development environment initialized.'
Write-Host 'Next: run Resolve-Dependencies.ps1, review the lock file, then Install-Dependencies.ps1.'
