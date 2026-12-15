[CmdletBinding()]
param(
    [string]$LockPath = (Join-Path $PSScriptRoot '../../external/dependencies/dependency-lock.json'),
    [ValidateSet('CurrentUser', 'AllUsers')]
    [string]$Scope = 'CurrentUser'
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $LockPath)) {
    throw "Lock file not found: $LockPath. Run Resolve-Dependencies.ps1 first."
}

$lock = Get-Content -LiteralPath $LockPath -Raw | ConvertFrom-Json
if ($lock.status -notin @('RESOLVED_REVIEW_REQUIRED', 'APPROVED')) {
    throw "Dependency lock is not resolved. Current status: $($lock.status)"
}

foreach ($dependency in $lock.modules) {
    $existing = Get-Module -ListAvailable -Name $dependency.name |
        Where-Object { $_.Version.ToString() -eq $dependency.version }

    if (-not $existing) {
        Install-Module -Name $dependency.name -RequiredVersion $dependency.version `
            -Repository $dependency.repository -Scope $Scope -Force -ErrorAction Stop
    }
}
Write-Host 'Pinned dependencies installed.'
