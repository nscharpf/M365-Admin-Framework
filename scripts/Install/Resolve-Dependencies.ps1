[CmdletBinding()]
param(
    [string]$ManifestPath = (Join-Path $PSScriptRoot '../../external/dependencies/dependencies.psd1'),
    [string]$LockPath = (Join-Path $PSScriptRoot '../../external/dependencies/dependency-lock.json')
)

$ErrorActionPreference = 'Stop'
$manifest = Import-PowerShellDataFile -Path $ManifestPath
$resolved = foreach ($dependency in $manifest.Modules) {
    $module = Find-Module -Name $dependency.Name -Repository $dependency.Repository -ErrorAction Stop
    [pscustomobject]@{
        name = $dependency.Name
        version = $module.Version.ToString()
        repository = $dependency.Repository
        scope = $dependency.Scope
    }
}

$lock = [ordered]@{
    schemaVersion = 1
    generated = (Get-Date).ToUniversalTime().ToString('o')
    status = 'RESOLVED_REVIEW_REQUIRED'
    modules = @($resolved)
    note = 'Review versions and compatibility, then commit this lock file.'
}

$lock | ConvertTo-Json -Depth 8 |
    Set-Content -LiteralPath $LockPath -Encoding utf8

Write-Host "Resolved dependency lock written to $LockPath"
