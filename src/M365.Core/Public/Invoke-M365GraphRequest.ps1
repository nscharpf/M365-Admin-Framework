function Invoke-M365GraphRequest {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [ValidateSet('GET', 'POST', 'PATCH', 'PUT', 'DELETE')]
        [string]$Method,

        [Parameter(Mandatory)]
        [string]$Uri,

        [Parameter()]
        [object]$Body,

        [Parameter()]
        [ValidateRange(1, 10)]
        [int]$MaxRetries = 4,

        [Parameter()]
        [switch]$AllPages
    )

    if (-not (Get-MgContext)) {
        throw 'Connect-M365 must be called before invoking Microsoft Graph.'
    }

    if ($Uri -match '^https?://' -and $Uri -notmatch '^https://graph\.microsoft\.com/') {
        throw 'Only Microsoft Graph URLs are accepted by this wrapper.'
    }

    $nextUri = $Uri
    $results = [System.Collections.Generic.List[object]]::new()

    do {
        $attempt = 0
        do {
            try {
                $parameters = @{
                    Method      = $Method
                    Uri         = $nextUri
                    ErrorAction = 'Stop'
                }

                if ($PSBoundParameters.ContainsKey('Body')) {
                    $parameters.Body = $Body
                }

                $response = Invoke-MgGraphRequest @parameters
                break
            }
            catch {
                $attempt++
                if ($attempt -ge $MaxRetries) {
                    Write-M365LogInternal -Level Error `
                        -Message "Graph request failed after $attempt attempt(s): $($_.Exception.Message)"
                    throw
                }

                $delay = [Math]::Min([Math]::Pow(2, $attempt), 30)
                Write-M365LogInternal -Level Warning `
                    -Message "Graph request failed; retry $attempt in $delay seconds."
                Start-Sleep -Seconds $delay
            }
        } while ($attempt -lt $MaxRetries)

        if ($response -is [System.Collections.IDictionary] -and $response.Contains('value')) {
            foreach ($item in $response.value) {
                $results.Add($item)
            }
            $nextUri = $response.'@odata.nextLink'
        }
        else {
            return $response
        }

        if (-not $AllPages) {
            break
        }
    } while ($nextUri)

    return $results.ToArray()
}
