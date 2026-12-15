function Disconnect-M365 {
    [CmdletBinding(SupportsShouldProcess)]
    param()

    if ($PSCmdlet.ShouldProcess('Current Microsoft Graph session', 'Disconnect')) {
        Disconnect-MgGraph | Out-Null
        Write-M365LogInternal -Level Information -Message 'Disconnected from Microsoft Graph.'
    }
}
