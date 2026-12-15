function Write-M365LogInternal {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Message,
        [ValidateSet('Debug', 'Information', 'Warning', 'Error')]
        [string]$Level = 'Information'
    )

    $timestamp = (Get-Date).ToUniversalTime().ToString('o')
    $line = "[$timestamp] [$Level] $Message"

    switch ($Level) {
        'Debug'       { Write-Debug $line }
        'Information' { Write-Information $line -InformationAction Continue }
        'Warning'     { Write-Warning $line }
        'Error'       { Write-Error $line -ErrorAction Continue }
    }

    if ($script:M365LogPath) {
        $directory = Split-Path -Parent $script:M365LogPath
        if (-not (Test-Path -LiteralPath $directory)) {
            $null = New-Item -ItemType Directory -Path $directory -Force
        }
        Add-Content -LiteralPath $script:M365LogPath -Value $line
    }
}
