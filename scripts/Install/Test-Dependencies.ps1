[CmdletBinding()]
param(
    [string]$LockPath = (Join-Path $PSScriptRoot '../../external/dependencies/dependency-lock.json')
)

$ErrorActionPreference = 'Stop'
$lock = Get-Content -LiteralPath $LockPath -Raw | ConvertFrom-Json
$missing = foreach ($dependency in $lock.modules) {
    $found = Get-Module -ListAvailable -Name $dependency.name |
        Where-Object { $_.Version.ToString() -eq $dependency.version }
    if (-not $found) { $dependency.name }
}
if ($missing) {
    throw "Missing pinned dependencies: $($missing -join ', ')"
}
Write-Host 'All locked dependencies are installed.'
