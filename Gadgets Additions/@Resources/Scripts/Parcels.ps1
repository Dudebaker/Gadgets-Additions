<#
    Parcels.ps1 - Gadgets Additions "Parcels" skin helper
    Queries the parcelsapp.com API v5 for one or more tracking numbers.

    Output (UTF-8, one line per non-empty requested number, in input order):
        index|status|lastStateText|location|date|carrier|origin|destination
    status: transit|arrived|pickup|delivered|returned|cancelled|archive|unknown|pending|notfound
    date:   yyyy-MM-dd HH:mm (local time) if parseable, otherwise the raw value
    On a global failure a single line is printed:
        ERR|<code>|<message>
#>
param(
    [string]$ApiKey = '',
    [string]$Language = 'en',
    [string]$DestinationCountry = '',
    [string]$Numbers = ''
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

$script:Utf8 = New-Object System.Text.UTF8Encoding($false)
try { [Console]::OutputEncoding = $script:Utf8 } catch { }

$script:BaseUrl = 'https://parcelsapp.com/api/v5/trackings'
$script:PollIntervalSeconds = 3
$script:PollMaxSeconds = 45
# Last raw API response (tracking data only, never the API key) for diagnosis
$script:DebugFile = Join-Path ([IO.Path]::GetTempPath()) 'GadgetsAdditions-Parcels-response.json'

function Write-Line([string]$Text) {
    [Console]::Out.Write($Text + "`n")
}

function Get-Clean($Value) {
    if ($null -eq $Value) { return '' }
    $s = [string]$Value
    $s = $s -replace '[\r\n\t|]+', ' '
    $s = $s -replace '\s{2,}', ' '
    return $s.Trim()
}

function Exit-WithError([string]$Code, [string]$Message) {
    Write-Line ('ERR|' + (Get-Clean $Code) + '|' + (Get-Clean $Message))
    [Console]::Out.Flush()
    exit 1
}

function Get-Text($Value) {
    # API fields may be plain strings or small objects; return a readable string
    if ($null -eq $Value) { return '' }
    if ($Value -is [string]) { return $Value }
    if ($Value -is [ValueType]) { return [string]$Value }
    foreach ($p in @('name', 'title', 'country', 'value')) {
        $v = $Value.$p
        if ($v) { return [string]$v }
    }
    return ''
}

function Get-CodeText([string]$Code) {
    if (-not $Code) { return '' }
    $s = ($Code -replace '_', ' ').ToLowerInvariant()
    return $s.Substring(0, 1).ToUpperInvariant() + $s.Substring(1)
}

function Get-NormalizedNumber([string]$Number) {
    if ($null -eq $Number) { return '' }
    return (($Number -replace '\s', '').ToUpperInvariant())
}

function Read-ResponseBody($Response) {
    $stream = $null
    $reader = $null
    try {
        $stream = $Response.GetResponseStream()
        $reader = New-Object System.IO.StreamReader($stream, $script:Utf8)
        return $reader.ReadToEnd()
    }
    finally {
        if ($reader) { $reader.Close() }
        if ($stream) { $stream.Close() }
        $Response.Close()
    }
}

function Invoke-Api([string]$Method, [string]$Url, [string]$Body) {
    $text = $null
    try {
        $req = [System.Net.HttpWebRequest]::Create($Url)
        $req.Method = $Method
        $req.Accept = 'application/json'
        $req.UserAgent = 'Rainmeter-GadgetsAdditions-Parcels/1.0'
        $req.Timeout = 30000
        $req.ReadWriteTimeout = 30000
        $req.AutomaticDecompression = [System.Net.DecompressionMethods]::GZip -bor [System.Net.DecompressionMethods]::Deflate
        $req.Headers.Add('Authorization', 'Bearer ' + $ApiKey)
        if ($Body) {
            $bytes = $script:Utf8.GetBytes($Body)
            $req.ContentType = 'application/json'
            $req.ContentLength = $bytes.Length
            $rs = $req.GetRequestStream()
            $rs.Write($bytes, 0, $bytes.Length)
            $rs.Close()
        }
        $text = Read-ResponseBody ($req.GetResponse())
    }
    catch {
        $ex = $_.Exception
        while ($ex -and -not ($ex -is [System.Net.WebException])) { $ex = $ex.InnerException }
        if (-not $ex) { Exit-WithError 'ERROR' $_.Exception.Message }
        if ($null -eq $ex.Response) { Exit-WithError 'NETWORK' $ex.Message }

        $status = [int]$ex.Response.StatusCode
        $code = [string]$status
        $msg = [string]$ex.Response.StatusDescription
        $errText = ''
        try { $errText = Read-ResponseBody $ex.Response } catch { }
        if ($errText) {
            try {
                $j = $errText | ConvertFrom-Json
                if ($j.error -is [string]) { $code = $j.error }
                elseif ($j.error) {
                    if ($j.error.code) { $code = [string]$j.error.code }
                    if ($j.error.message) { $msg = [string]$j.error.message }
                }
                if ($j.code) { $code = [string]$j.code }
                if ($j.message) { $msg = [string]$j.message }
                if ($j.description) { $msg = [string]$j.description }
            }
            catch { }
        }
        if ($code -eq [string]$status) {
            switch ($status) {
                401 { $code = 'INVALID_API_KEY' }
                402 { $code = 'SUBSCRIPTION_LIMIT_REACHED' }
                429 { $code = 'RATE_LIMITED' }
            }
        }
        Exit-WithError $code $msg
    }

    try { [IO.File]::WriteAllText($script:DebugFile, $text, $script:Utf8) } catch { }
    try { return ($text | ConvertFrom-Json) }
    catch { Exit-WithError 'PARSE' 'Invalid response from parcelsapp.com' }
}

function Test-Done($Response) {
    if ($null -eq $Response) { return $true }
    if ($Response.done -eq $true) { return $true }
    if ([string]$Response.status -eq 'completed') { return $true }
    return $false
}

function Add-Rejected($Response, [hashtable]$Map) {
    if ($null -eq $Response -or $null -eq $Response.rejected) { return }
    foreach ($r in @($Response.rejected)) {
        if ($null -eq $r) { continue }
        $key = Get-NormalizedNumber ([string]$r.tracking_number)
        if (-not $key) { continue }
        $msg = Get-Text $r.message
        if (-not $msg) { $msg = Get-CodeText (Get-Text $r.code) }
        $Map[$key] = $msg
    }
}

function Add-Results($Response, [hashtable]$Map) {
    if ($null -eq $Response -or $null -eq $Response.results) { return }
    foreach ($r in @($Response.results)) {
        if ($null -eq $r) { continue }
        $key = Get-NormalizedNumber ([string]$r.tracking_number)
        if ($key) { $Map[$key] = $r }
    }
}

function Format-Date([string]$Value) {
    if (-not $Value) { return '' }
    $styles = [System.Globalization.DateTimeStyles]::AssumeUniversal -bor [System.Globalization.DateTimeStyles]::AdjustToUniversal
    $dt = [DateTime]::MinValue
    if ([DateTime]::TryParse($Value, [System.Globalization.CultureInfo]::InvariantCulture, $styles, [ref]$dt)) {
        # Values with explicit offset/Z are converted to local time, others are kept as given
        if ($Value -match '(Z|[+-]\d{2}:?\d{2})$') { $dt = $dt.ToLocalTime() }
        else {
            $dt2 = [DateTime]::MinValue
            if ([DateTime]::TryParse($Value, [System.Globalization.CultureInfo]::InvariantCulture, [System.Globalization.DateTimeStyles]::None, [ref]$dt2)) { $dt = $dt2 }
        }
        return $dt.ToString('yyyy-MM-dd HH:mm', [System.Globalization.CultureInfo]::InvariantCulture)
    }
    return $Value
}

function Format-Result([int]$Index, $Result) {
    $shipment = $Result.shipment
    if ($null -eq $shipment -and $null -ne $Result.states) { $shipment = $Result }

    if ($null -eq $shipment -and [string]$Result.state -eq 'processing') {
        return ('{0}|pending|||||||' -f $Index)
    }
    if ($null -eq $shipment) {
        $text = Get-Text $Result.error
        if (-not $text) { $text = Get-Text $Result.message }
        if (-not $text) { $text = Get-Text $Result.state }
        return ('{0}|notfound|{1}|||||' -f $Index, (Get-Clean $text))
    }

    $status = ([string]$shipment.status).Trim().ToLowerInvariant()
    $states = @()
    if ($null -ne $shipment.states) { $states = @($shipment.states) }
    $errorText = Get-CodeText (Get-Text $shipment.error)
    if (-not $status) {
        if ($states.Count -gt 0) { $status = 'transit' }
        elseif ($errorText) { $status = 'notfound' }
        elseif ([string]$Result.state -eq 'processing') { $status = 'pending' }
        else { $status = 'unknown' }
    }

    $last = $null
    if ($states.Count -gt 0) { $last = $states[0] }

    $text = ''; $location = ''; $date = ''; $carrier = ''
    if ($null -ne $last) {
        $text = Get-Text $last.state
        $location = Get-Text $last.location
        $date = Format-Date (Get-Text $last.date)
        $c = $last.carrier
        if ($null -ne $c -and $c -is [ValueType] -and $null -ne $shipment.carriers) {
            # some API versions return the carrier as index into shipment.carriers
            $list = @($shipment.carriers)
            if ([int]$c -ge 0 -and [int]$c -lt $list.Count) { $carrier = Get-Text $list[[int]$c] }
        }
        elseif ($null -ne $c) { $carrier = Get-Text $c }
    }
    if (-not $carrier -and $null -ne $shipment.detectedCarrier) { $carrier = Get-Text $shipment.detectedCarrier }
    if (-not $text) {
        if ($null -ne $shipment.lastState) { $text = Get-Text $shipment.lastState.state }
    }
    # No events: show why (carrier error such as ADDITIONAL_FIELDS_REQUIRED / TIMEDOUT, or the final notice)
    if (-not $text) { $text = $errorText }
    if (-not $text) { $text = Get-Text $shipment.final_status }

    $origin = Get-Text $shipment.origin
    $destination = Get-Text $shipment.destination

    $fields = @([string]$Index, $status, $text, $location, $date, $carrier, $origin, $destination)
    return (($fields | ForEach-Object { Get-Clean $_ }) -join '|')
}

try {
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    }
    catch { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 }

    $ApiKey = ([string]$ApiKey).Trim()
    if (-not $ApiKey) { Exit-WithError 'MISSING_API_KEY' 'API key missing' }

    $requested = @()
    $i = 0
    foreach ($n in ([string]$Numbers -split ',')) {
        $i++
        $requested += , @($i, (Get-NormalizedNumber $n))
    }

    $unique = New-Object System.Collections.ArrayList
    foreach ($r in $requested) {
        if ($r[1] -and -not $unique.Contains($r[1])) { [void]$unique.Add($r[1]) }
    }
    if ($unique.Count -eq 0) { Exit-WithError 'NO_NUMBERS' 'No tracking numbers' }

    $lang = ([string]$Language).Trim().ToLowerInvariant()
    if (-not $lang) { $lang = 'en' }
    $dest = ([string]$DestinationCountry).Trim()

    $shipments = @()
    foreach ($n in $unique) {
        $s = [ordered]@{ tracking_number = $n }
        if ($dest) { $s['destination_country'] = $dest }
        $shipments += New-Object PSObject -Property $s
    }
    $bodyObj = New-Object PSObject -Property ([ordered]@{ language = $lang; shipments = $shipments })
    $body = $bodyObj | ConvertTo-Json -Depth 5 -Compress

    $map = @{}
    $rejected = @{}
    $response = Invoke-Api 'POST' $script:BaseUrl $body
    Add-Rejected $response $rejected
    if ($response.error -and $null -eq $response.results) {
        Exit-WithError (Get-Text $response.error) (Get-Text $response.message)
    }
    Add-Results $response $map

    $requestId = [string]$response.request_id
    $deadline = (Get-Date).AddSeconds($script:PollMaxSeconds)
    while (-not (Test-Done $response) -and $requestId -and (Get-Date) -lt $deadline) {
        Start-Sleep -Seconds $script:PollIntervalSeconds
        $response = Invoke-Api 'GET' ($script:BaseUrl + '/' + [Uri]::EscapeDataString($requestId)) $null
        Add-Results $response $map
        Add-Rejected $response $rejected
    }

    $out = New-Object System.Text.StringBuilder
    foreach ($r in $requested) {
        if (-not $r[1]) { continue }
        if ($map.ContainsKey($r[1])) {
            [void]$out.Append((Format-Result $r[0] $map[$r[1]])).Append("`n")
        }
        elseif ($rejected.ContainsKey($r[1])) {
            [void]$out.Append(('{0}|notfound|{1}|||||' -f $r[0], (Get-Clean $rejected[$r[1]]))).Append("`n")
        }
        else {
            [void]$out.Append(('{0}|pending|||||||' -f $r[0])).Append("`n")
        }
    }
    [Console]::Out.Write($out.ToString())
    [Console]::Out.Flush()
    exit 0
}
catch {
    Exit-WithError 'ERROR' $_.Exception.Message
}
