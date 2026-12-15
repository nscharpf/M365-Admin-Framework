function Get-M365Configuration {
    [CmdletBinding()]
    param(
        [string]$Path
    )

    $configuration = Get-M365ConfigurationInternal -Path $Path
    $script:M365Configuration = $configuration

    if ($configuration.Logging.Enabled -and $configuration.Logging.Path) {
        $logDirectory = [System.IO.Path]::GetFullPath(
            (Join-Path (Get-Location) $configuration.Logging.Path)
        )
        $script:M365LogPath = Join-Path $logDirectory 'm365-framework.log'
    }

    return $configuration
}
