[CmdletBinding()]
param(
    [ValidateSet('CurrentUser')]
    [string]$Scope = 'CurrentUser'
)

$ErrorActionPreference = 'Stop'
$repositoryRoot = Resolve-Path (Join-Path $PSScriptRoot '../..')
$sourceRoot = Join-Path $repositoryRoot 'src'
$modulePath = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'PowerShell/Modules'

if (-not (Test-Path -LiteralPath $modulePath)) {
    $null = New-Item -ItemType Directory -Path $modulePath -Force
}

foreach ($moduleDirectory in Get-ChildItem -LiteralPath $sourceRoot -Directory) {
    $destination = Join-Path $modulePath $moduleDirectory.Name
    if (Test-Path -LiteralPath $destination) {
        Remove-Item -LiteralPath $destination -Recurse -Force
    }
    Copy-Item -LiteralPath $moduleDirectory.FullName -Destination $destination -Recurse
    Write-Host "Installed local module: $($moduleDirectory.Name)"
}

Write-Host "Local modules copied to $modulePath"
