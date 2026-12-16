function Get-A1ConfigRoot {
    if ($env:ACTION1TOOLKIT_HOME) { return $env:ACTION1TOOLKIT_HOME }
    if ($env:LOCALAPPDATA) { return (Join-Path $env:LOCALAPPDATA 'Action1Toolkit') }
    return (Join-Path $HOME '.config/Action1Toolkit')
}

function Test-A1Windows { [Environment]::OSVersion.Platform -eq [PlatformID]::Win32NT }

function Read-A1ProfileFile {
    param([string]$Name)
    $root = Get-A1ConfigRoot
    if (-not $Name) { $Name = $script:CurrentProfile }
    if (-not $Name) {
        $default = Join-Path $root 'default.txt'
        if (Test-Path $default) { $Name = (Get-Content $default -Raw).Trim() }
    }
    if (-not $Name) { throw 'No Action1 profile selected. Run Set-A1Profile first.' }
    $file = Join-Path $root "$Name.profile.xml"
    if (-not (Test-Path $file)) { throw "Action1 profile '$Name' was not found. Run Set-A1Profile -Name $Name." }
    Import-Clixml -Path $file
}

function Get-A1Secret {
    param($Config)
    if ($Config.SecretName) { return (Get-Secret -Name $Config.SecretName) }
    return $Config.Secret
}

function ConvertFrom-A1SecureString {
    param([securestring]$Secure)
    (New-Object System.Net.NetworkCredential('', $Secure)).Password
}

function Send-A1Http {
    # One HTTP exchange. Redirects are never followed: 308 is meaningful to uploads.
    param([string]$Method, [string]$Uri, [hashtable]$Headers, [byte[]]$Content, [string]$ContentType)
    if (-not $script:Http) {
        $handler = New-Object System.Net.Http.HttpClientHandler
        $handler.AllowAutoRedirect = $false
        $script:Http = New-Object System.Net.Http.HttpClient($handler)
        $script:Http.Timeout = [TimeSpan]::FromMinutes(15)
    }
    $request = New-Object System.Net.Http.HttpRequestMessage((New-Object System.Net.Http.HttpMethod($Method)), $Uri)
    if ($null -ne $Content) {
        $request.Content = New-Object System.Net.Http.ByteArrayContent(, $Content)
        if ($ContentType) { $null = $request.Content.Headers.TryAddWithoutValidation('Content-Type', $ContentType) }
    }
    foreach ($key in $Headers.Keys) {
        if ($key -like 'Content-*') { $null = $request.Content.Headers.TryAddWithoutValidation($key, [string]$Headers[$key]) }
        else { $null = $request.Headers.TryAddWithoutValidation($key, [string]$Headers[$key]) }
    }
    $response = $script:Http.SendAsync($request).GetAwaiter().GetResult()
    $responseHeaders = @{}
    foreach ($h in $response.Headers) { $responseHeaders[$h.Key] = ($h.Value -join ', ') }
    foreach ($h in $response.Content.Headers) { $responseHeaders[$h.Key] = ($h.Value -join ', ') }
    [pscustomobject]@{
        StatusCode = [int]$response.StatusCode
        Headers    = $responseHeaders
        Bytes      = $response.Content.ReadAsByteArrayAsync().GetAwaiter().GetResult()
    }
}

function Get-A1Token {
    param($Config, [switch]$Force)
    $cached = $script:Tokens[$Config.Name]
    if (-not $Force -and $cached -and $cached.Expires -gt (Get-Date)) { return $cached.Token }
    $body = @{ client_id = $Config.ClientId; client_secret = (ConvertFrom-A1SecureString (Get-A1Secret $Config)) } | ConvertTo-Json
    $response = Send-A1Http -Method POST -Uri "$($Config.BaseUrl)/oauth2/token" -Headers @{} `
        -Content ([Text.Encoding]::UTF8.GetBytes($body)) -ContentType 'application/json'
    if ($response.StatusCode -ne 200) {
        throw "Action1 authentication failed (HTTP $($response.StatusCode)) for profile '$($Config.Name)'. Check the client ID, secret and region."
    }
    $token = [Text.Encoding]::UTF8.GetString($response.Bytes) | ConvertFrom-Json
    $script:Tokens[$Config.Name] = @{ Token = $token.access_token; Expires = (Get-Date).AddSeconds([int]$token.expires_in - 60) }
    $token.access_token
}

function ConvertTo-A1QueryString {
    param([System.Collections.IDictionary]$Values)
    $pairs = foreach ($key in ($Values.Keys | Sort-Object)) {
        $value = $Values[$key]
        if ($null -eq $value) { continue }
        if ($value -is [bool]) { $value = if ($value) { 'yes' } else { 'no' } }
        elseif ($value -is [datetime]) { $value = $value.ToString('yyyy-MM-dd') }
        elseif ($value -is [array]) { $value = $value -join ',' }
        '{0}={1}' -f [uri]::EscapeDataString($key), [uri]::EscapeDataString([string]$value)
    }
    $pairs -join '&'
}

function Write-A1Debug {
    # Method, address and status only: never headers or bodies.
    param([string]$Message)
    if ($script:DebugLog) { Add-Content -LiteralPath $script:DebugLog -Value "$(Get-Date -Format o) $Message" }
}

function Send-A1Request {
    # Authenticated request with token refresh and rate-limit handling.
    param($Config, [string]$Method, [string]$Path, [System.Collections.IDictionary]$QueryValues, $Body, [byte[]]$ContentBytes, [hashtable]$Headers)
    $uri = $Config.BaseUrl + $Path
    if ($QueryValues -and $QueryValues.Count) {
        $qs = ConvertTo-A1QueryString $QueryValues
        if ($qs) { $uri += "?$qs" }
    }
    $content = $null; $type = $null
    if ($ContentBytes) { $content = $ContentBytes; $type = 'application/octet-stream' }
    elseif ($null -ne $Body) {
        $content = [Text.Encoding]::UTF8.GetBytes((ConvertTo-Json -InputObject $Body -Depth 30)); $type = 'application/json'
    }
    elseif ($Method -ne 'GET' -and $Method -ne 'DELETE') { $content = New-Object byte[] 0 }
    $refreshed = $false
    for ($attempt = 0; ; $attempt++) {
        $all = @{ Authorization = "Bearer $(Get-A1Token $Config)"; Accept = '*/*' }
        if ($Headers) { foreach ($k in $Headers.Keys) { $all[$k] = $Headers[$k] } }
        Write-Verbose "$Method $uri"
        $response = Send-A1Http -Method $Method -Uri $uri -Headers $all -Content $content -ContentType $type
        if ($response.StatusCode -eq 401 -and -not $refreshed) { $null = Get-A1Token $Config -Force; $refreshed = $true; continue }
        if ($response.StatusCode -eq 429 -and $attempt -lt 5) {
            $wait = [int][math]::Pow(2, $attempt + 1)
            if ($response.Headers['Retry-After'] -match '^\d+$') { $wait = [int]$response.Headers['Retry-After'] }
            elseif ([Text.Encoding]::UTF8.GetString($response.Bytes) -match '"retry_after"\s*:\s*"?(\d+)') { $wait = [int]$Matches[1] }
            Write-Warning "Action1 rate limit reached; waiting $wait seconds."
            Start-Sleep -Seconds $wait
            continue
        }
        break
    }
    Write-A1Debug "$Method $uri -> $($response.StatusCode)"
    if ($response.StatusCode -ge 400) {
        $detail = [Text.Encoding]::UTF8.GetString($response.Bytes)
        throw "Action1 API $Method $Path failed: HTTP $($response.StatusCode). $detail"
    }
    $response
}

function ConvertFrom-A1Response {
    param($Response)
    if (-not $Response.Bytes.Length) { return }
    $text = [Text.Encoding]::UTF8.GetString($Response.Bytes)
    if ($Response.Headers['Content-Type'] -like '*json*') { return ($text | ConvertFrom-Json) }
    $text
}

function Get-A1OrganizationList {
    param($Config)
    $query = @{}
    do {
        $page = ConvertFrom-A1Response (Send-A1Request -Config $Config -Method GET -Path '/organizations' -QueryValues $query)
        if (-not $page) { return }
        $page.items
        $query = Get-A1NextQuery $page $query
    } while ($query)
}

function Get-A1NextQuery {
    # Returns the query for the next page, or nothing when this is the last one.
    param($Page, [System.Collections.IDictionary]$Current)
    if (-not $Page.PSObject.Properties['next_page'] -or -not $Page.next_page) { return }
    $next = @{}
    foreach ($k in $Current.Keys) { $next[$k] = $Current[$k] }
    $changed = $false
    foreach ($pair in (($Page.next_page -split '\?', 2)[-1] -split '&')) {
        $name, $value = $pair -split '=', 2
        if ($null -eq $value) { continue }
        $name = [uri]::UnescapeDataString($name); $value = [uri]::UnescapeDataString($value)
        if ([string]$next[$name] -ne $value) { $next[$name] = $value; $changed = $true }
    }
    if ($changed) { $next }
}

function Resolve-A1OrganizationId {
    param($Config, [string]$OrganizationId)
    if ($OrganizationId) { return $OrganizationId }
    if ($Config.DefaultOrganizationId) { return $Config.DefaultOrganizationId }
    if (-not $script:OrgCache[$Config.Name]) { $script:OrgCache[$Config.Name] = @(Get-A1OrganizationList $Config) }
    $orgs = @($script:OrgCache[$Config.Name])
    if ($orgs.Count -eq 1) { return $orgs[0].id }
    $list = ($orgs | ForEach-Object { "$($_.name) [$($_.id)]" }) -join '; '
    throw "Specify -OrganizationId, or set a default with Set-A1DefaultOrganization. Available: $list"
}

function Merge-A1Body {
    param($Body, [hashtable]$Fields)
    if ($Fields.Count -eq 0) { return $Body }
    if ($null -eq $Body) { return $Fields }
    $merged = @{}
    if ($Body -is [System.Collections.IDictionary]) { foreach ($k in $Body.Keys) { $merged[$k] = $Body[$k] } }
    else { foreach ($p in $Body.PSObject.Properties) { $merged[$p.Name] = $p.Value } }
    foreach ($k in $Fields.Keys) { $merged[$k] = $Fields[$k] }
    $merged
}

function Invoke-A1Operation {
    param(
        [string]$Method, [string]$Path, [hashtable]$PathValues, [hashtable]$QueryValues, [hashtable]$ExtraQuery,
        [string]$ProfileName, [string]$OrganizationId, [switch]$AllOrganizations, [switch]$All,
        $Body, [string]$OutFile, [byte[]]$ContentBytes, [hashtable]$Headers, [switch]$ReturnResponse, $Cmdlet
    )
    $config = Read-A1ProfileFile $ProfileName
    if ($Method -ne 'GET' -and $config.ReadOnly) {
        throw "Profile '$($config.Name)' is read-only, so $Method $Path was not sent."
    }
    $query = @{}
    foreach ($source in $QueryValues, $ExtraQuery) {
        if ($source) { foreach ($k in $source.Keys) { if ($null -ne $source[$k]) { $query[$k] = $source[$k] } } }
    }
    $targets = @($null)
    if ($Path -like '*{orgId}*') {
        if ($AllOrganizations) {
            if ($OrganizationId) { throw 'Use either -OrganizationId or -AllOrganizations.' }
            $targets = @(Get-A1OrganizationList $config)
        }
        else { $targets = @([pscustomobject]@{ id = (Resolve-A1OrganizationId $config $OrganizationId); name = $null }) }
    }
    foreach ($org in $targets) {
        $resolved = $Path
        if ($org) { $resolved = $resolved.Replace('{orgId}', [uri]::EscapeDataString($org.id)) }
        foreach ($k in $PathValues.Keys) {
            if (-not $resolved.Contains("{$k}")) { continue }
            if (-not $PathValues[$k]) { throw "A value for '$k' is required." }
            $resolved = $resolved.Replace("{$k}", [uri]::EscapeDataString([string]$PathValues[$k]))
        }
        if ($Cmdlet -and -not $Cmdlet.ShouldProcess("$resolved (profile $($config.Name))", $Method)) { continue }
        $pageQuery = $query
        do {
            $sent = $pageQuery
            $response = Send-A1Request -Config $config -Method $Method -Path $resolved -QueryValues $pageQuery -Body $Body -ContentBytes $ContentBytes -Headers $Headers
            if ($ReturnResponse) { $response; return }
            if ($OutFile) {
                $full = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutFile)
                [IO.File]::WriteAllBytes($full, $response.Bytes)
                Get-Item -LiteralPath $full
                return
            }
            $result = ConvertFrom-A1Response $response
            $pageQuery = $null
            if ($null -eq $result) { break }
            # Some lists omit next_page, and a few return nothing but 'items'.
            $isPage = $result -isnot [string] -and $result -isnot [array] -and $result.PSObject.Properties['items'] -and
                (-not $result.PSObject.Properties['id'] -or $result.PSObject.Properties['next_page'] -or $result.PSObject.Properties['total_items'])
            $output = if ($isPage) { $result.items } else { $result }
            foreach ($item in $output) {
                if ($AllOrganizations -and $item -is [psobject]) {
                    $item | Add-Member -NotePropertyName OrganizationId -NotePropertyValue $org.id -Force
                    $item | Add-Member -NotePropertyName OrganizationName -NotePropertyValue $org.name -Force
                }
                $item
            }
            if ($isPage -and $result.PSObject.Properties['next_page'] -and $result.next_page) {
                if ($All) { $pageQuery = Get-A1NextQuery $result $sent }
                else { Write-Warning 'More results are available. Use -All to retrieve every page.' }
            }
        } while ($pageQuery)
    }
}
