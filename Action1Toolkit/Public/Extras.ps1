# Conveniences built on the API functions: backup and restore, cleanup, CSV export, action builders.

function Set-A1Debug {
<#
.SYNOPSIS
Log each request (time, method, address, status) to a file. Headers and bodies are never written.
.EXAMPLE
Set-A1Debug -Path .\action1.log
.EXAMPLE
Set-A1Debug -Off
#>
    [CmdletBinding(DefaultParameterSetName = 'On')]
    param(
        [Parameter(Mandatory, ParameterSetName = 'On')][string]$Path,
        [Parameter(Mandatory, ParameterSetName = 'Off')][switch]$Off
    )
    if ($Off) { $script:DebugLog = $null; return }
    $script:DebugLog = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Path)
}

function Find-A1Organization {
    <# .SYNOPSIS Find organizations by name (wildcards allowed). #>
    param([Parameter(Mandatory, Position = 0)][string]$Name, [string]$ProfileName)
    Get-A1Organization -ProfileName $ProfileName -All 3>$null | Where-Object { $_.name -like $Name }
}

function Get-A1ScopeArgument {
    param([string]$OrganizationId, [string]$ProfileName)
    $a = @{ ProfileName = $ProfileName }
    if ($OrganizationId) { $a.OrganizationId = $OrganizationId }
    $a
}

function Save-A1Json {
    param([object[]]$Items, [string]$Path)
    $full = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Path)
    $json = ConvertTo-Json -InputObject @($Items) -Depth 30
    [IO.File]::WriteAllText($full, $json)
    Get-Item -LiteralPath $full
}

function Read-A1Json {
    param([string]$Path)
    $data = Get-Content -LiteralPath $Path -Raw | ConvertFrom-Json
    foreach ($item in $data) { $item }
}

function Select-A1Property {
    # Copy only the named, non-empty properties into a request body.
    param($InputObject, [string[]]$Name)
    $body = @{}
    foreach ($n in $Name) {
        $p = $InputObject.PSObject.Properties[$n]
        if ($p -and $null -ne $p.Value -and "$($p.Value)" -ne '') { $body[$n] = $p.Value }
    }
    $body
}

function Export-A1Organization {
    <# .SYNOPSIS Save the organizations to a JSON file. #>
    param([Parameter(Mandatory)][string]$Path, [string]$ProfileName)
    Save-A1Json -Items @(Get-A1Organization -ProfileName $ProfileName -All) -Path $Path
}

function Import-A1Organization {
    <# .SYNOPSIS Create organizations from an export. Names that already exist are skipped. #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param([Parameter(Mandatory)][string]$Path, [string]$ProfileName)
    $existing = @(Get-A1Organization -ProfileName $ProfileName -All | ForEach-Object { $_.name })
    foreach ($item in Read-A1Json $Path) {
        if ($existing -contains $item.name) { Write-Verbose "Skipping existing organization $($item.name)"; continue }
        if ($PSCmdlet.ShouldProcess($item.name, 'Create organization')) {
            New-A1Organization -ProfileName $ProfileName -Body (Select-A1Property $item name, description) -Confirm:$false
        }
    }
}

function Export-A1User {
    <# .SYNOPSIS Save users to a JSON file. Action1 does not return passwords. #>
    param([Parameter(Mandatory)][string]$Path, [string]$ProfileName)
    Save-A1Json -Items @(Get-A1User -ProfileName $ProfileName -All) -Path $Path
}

function Export-A1UserRole {
    <# .SYNOPSIS Save each user's roles to a JSON file. #>
    param([Parameter(Mandatory)][string]$Path, [string]$ProfileName)
    $rows = foreach ($user in Get-A1User -ProfileName $ProfileName -All) {
        [pscustomobject]@{ user = $user; roles = @(Get-A1UserRole -ProfileName $ProfileName -UserId $user.id -All) }
    }
    Save-A1Json -Items @($rows) -Path $Path
}

function Import-A1User {
    <# .SYNOPSIS Create missing users (matched on email) from an export. API users are skipped. #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param([Parameter(Mandatory)][string]$Path, [string]$ProfileName)
    $existing = @(Get-A1User -ProfileName $ProfileName -All | ForEach-Object { (Select-A1Property $_ email)['email'] })
    foreach ($item in Read-A1Json $Path) {
        $body = Select-A1Property $item email, first_name, last_name, phone, timezone, enabled, session_timeout
        if (-not $body.email -or $existing -contains $body.email) { continue }
        if ((Select-A1Property $item user_type)['user_type'] -eq 'API') { continue }
        if ($PSCmdlet.ShouldProcess($body.email, 'Create user')) {
            New-A1User -ProfileName $ProfileName -Body $body -Confirm:$false
        }
    }
}

function Export-A1Endpoint {
    <# .SYNOPSIS Save endpoints to a JSON file. #>
    param([Parameter(Mandatory)][string]$Path, [string]$OrganizationId, [string]$ProfileName)
    $scope = Get-A1ScopeArgument $OrganizationId $ProfileName
    Save-A1Json -Items @(Get-A1Endpoint @scope -All) -Path $Path
}

function Export-A1EndpointGroup {
    <# .SYNOPSIS Save endpoint groups and their filters to a JSON file. #>
    param([Parameter(Mandatory)][string]$Path, [string]$OrganizationId, [string]$ProfileName)
    $scope = Get-A1ScopeArgument $OrganizationId $ProfileName
    Save-A1Json -Items @(Get-A1EndpointGroup @scope -All) -Path $Path
}

function Export-A1EndpointGroupMember {
    <# .SYNOPSIS Save a group's current members to a JSON file. #>
    param([Parameter(Mandatory)][string]$Path, [Parameter(Mandatory)][string]$GroupId, [string]$OrganizationId, [string]$ProfileName)
    $scope = Get-A1ScopeArgument $OrganizationId $ProfileName
    Save-A1Json -Items @(Get-A1EndpointGroupMember @scope -GroupId $GroupId -All) -Path $Path
}

function Import-A1EndpointGroup {
    <# .SYNOPSIS Create groups from an export in the chosen organization. Existing names are skipped. #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param([Parameter(Mandatory)][string]$Path, [string]$OrganizationId, [string]$ProfileName)
    $scope = Get-A1ScopeArgument $OrganizationId $ProfileName
    $existing = @(Get-A1EndpointGroup @scope -All | ForEach-Object { $_.name })
    foreach ($item in Read-A1Json $Path) {
        if ($existing -contains $item.name) { Write-Verbose "Skipping existing group $($item.name)"; continue }
        $body = Select-A1Property $item name, description, include_filter, exclude_filter, include_filter_logic, exclude_filter_logic, uptime_alerts
        # Filters must stay arrays even with a single entry.
        foreach ($f in 'include_filter', 'exclude_filter') { if ($body.ContainsKey($f)) { $body[$f] = @($body[$f]) } }
        if ($PSCmdlet.ShouldProcess($item.name, 'Create endpoint group')) {
            New-A1EndpointGroup @scope -Body $body -Confirm:$false
        }
    }
}

function Add-A1EndpointGroupMember {
    <# .SYNOPSIS Add endpoints to a group by ID. #>
    [CmdletBinding(SupportsShouldProcess)]
    param([Parameter(Mandatory)][string]$GroupId, [Parameter(Mandatory)][string[]]$EndpointId, [string]$OrganizationId, [string]$ProfileName)
    $scope = Get-A1ScopeArgument $OrganizationId $ProfileName
    $body = @($EndpointId | ForEach-Object { @{ method = 'POST'; data = @{ type = 'Endpoint'; endpoint_id = $_ } } })
    if ($PSCmdlet.ShouldProcess($GroupId, "Add $($body.Count) endpoint(s)")) {
        Update-A1EndpointGroupMember @scope -GroupId $GroupId -Body $body -Confirm:$false
    }
}

function Remove-A1EndpointGroupMember {
    <# .SYNOPSIS Remove endpoints from a group by ID. #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param([Parameter(Mandatory)][string]$GroupId, [Parameter(Mandatory)][string[]]$EndpointId, [string]$OrganizationId, [string]$ProfileName)
    $scope = Get-A1ScopeArgument $OrganizationId $ProfileName
    $body = @($EndpointId | ForEach-Object { @{ method = 'DELETE'; endpoint_id = $_ } })
    if ($PSCmdlet.ShouldProcess($GroupId, "Remove $($body.Count) endpoint(s)")) {
        Update-A1EndpointGroupMember @scope -GroupId $GroupId -Body $body -Confirm:$false
    }
}

function Set-A1CustomAttribute {
    <# .SYNOPSIS Set one custom attribute on an endpoint. #>
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][Alias('id')][string]$EndpointId,
        [Parameter(Mandatory)][string]$Name,
        [Parameter(Mandatory)][AllowEmptyString()][string]$Value,
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [string]$ProfileName
    )
    process {
        $scope = Get-A1ScopeArgument $OrganizationId $ProfileName
        if ($PSCmdlet.ShouldProcess($EndpointId, "Set custom attribute $Name")) {
            Set-A1Endpoint @scope -EndpointId $EndpointId -Body @{ "custom:$Name" = $Value } -Confirm:$false
        }
    }
}

function ConvertTo-A1DateTime {
    param([string]$Value)
    $parsed = [datetime]::MinValue
    $culture = [Globalization.CultureInfo]::InvariantCulture
    $styles = [Globalization.DateTimeStyles]::None
    if ([datetime]::TryParseExact($Value, 'yyyy-MM-dd_HH-mm-ss', $culture, $styles, [ref]$parsed)) { return $parsed }
    if ([datetime]::TryParse($Value, $culture, $styles, [ref]$parsed)) { return $parsed }
}

function Remove-A1DisconnectedEndpoint {
<#
.SYNOPSIS
Delete endpoints that are disconnected and have not been seen for a number of days.
.EXAMPLE
Remove-A1DisconnectedEndpoint -Days 60 -WhatIf
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param([ValidateRange(1, 3650)][int]$Days = 30, [string]$OrganizationId, [string]$ProfileName)
    $scope = Get-A1ScopeArgument $OrganizationId $ProfileName
    $cutoff = (Get-Date).AddDays(-$Days)
    foreach ($endpoint in @(Get-A1Endpoint @scope -All)) {
        if ($endpoint.status -ne 'Disconnected') { continue }
        $seen = ConvertTo-A1DateTime $endpoint.last_seen
        if (-not $seen) { Write-Warning "Skipping $($endpoint.name): last_seen '$($endpoint.last_seen)' was not understood."; continue }
        if ($seen -lt $cutoff -and $PSCmdlet.ShouldProcess("$($endpoint.name) (last seen $($endpoint.last_seen))", 'Delete endpoint')) {
            Remove-A1Endpoint @scope -EndpointId $endpoint.id -Confirm:$false
        }
    }
}

function Remove-A1DuplicateEndpoint {
<#
.SYNOPSIS
Delete older records of the same machine, keeping the one seen most recently.
.DESCRIPTION
Records match on serial number by default, or on MAC or name. Blank and placeholder values never
match, and a connected record is never deleted. Preview with -WhatIf first.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param([ValidateSet('serial', 'MAC', 'name')][string]$MatchOn = 'serial', [string]$OrganizationId, [string]$ProfileName)
    $scope = Get-A1ScopeArgument $OrganizationId $ProfileName
    $junk = '^(\s*|0+|none|n/?a|unknown|default string|to be filled by o\.?e\.?m\.?|system serial number)$'
    $groups = @(Get-A1Endpoint @scope -All) | Where-Object { "$($_.$MatchOn)".Trim() -notmatch $junk } |
        Group-Object -Property $MatchOn | Where-Object Count -gt 1
    foreach ($group in $groups) {
        $ordered = @($group.Group | Sort-Object { $d = ConvertTo-A1DateTime $_.last_seen; if ($d) { $d } else { [datetime]::MinValue } } -Descending)
        foreach ($old in ($ordered | Select-Object -Skip 1)) {
            if ($old.status -eq 'Connected') { Write-Warning "Keeping connected duplicate $($old.name)."; continue }
            if ($PSCmdlet.ShouldProcess("$($old.name) ($MatchOn $($group.Name))", 'Delete duplicate endpoint')) {
                Remove-A1Endpoint @scope -EndpointId $old.id -Confirm:$false
            }
        }
    }
}

function ConvertTo-A1CsvValue {
    # Flatten a value and stop spreadsheet programs reading it as a formula.
    param($Value)
    if ($null -eq $Value) { return '' }
    if ($Value -is [array] -or $Value -is [System.Management.Automation.PSCustomObject]) { $Value = ConvertTo-Json -InputObject $Value -Compress -Depth 10 }
    $text = [string]$Value
    if ($text -match '^[=+\-@\t\r]') { return "'$text" }
    $text
}

function Export-A1VulnerabilityEndpoint {
<#
.SYNOPSIS
Write a CSV of the endpoints affected by each CVE.
.DESCRIPTION
Without -CveId every open CVE is queried, one request each, which can take a long time under
Action1's rate limit.
#>
    param([Parameter(Mandatory)][string]$Path, [string[]]$CveId, [string]$OrganizationId, [string]$ProfileName)
    $scope = Get-A1ScopeArgument $OrganizationId $ProfileName
    if (-not $CveId) {
        $CveId = @(Get-A1Vulnerability @scope -All | ForEach-Object {
                if ($_.PSObject.Properties['cve_id']) { $_.cve_id } else { $_.id }
            })
    }
    $rows = foreach ($cve in $CveId) {
        foreach ($endpoint in Get-A1VulnerabilityEndpoint @scope -CveId $cve -All) {
            $row = [ordered]@{ CveId = $cve }
            foreach ($p in $endpoint.PSObject.Properties) { $row[$p.Name] = ConvertTo-A1CsvValue $p.Value }
            [pscustomobject]$row
        }
    }
    if (-not $rows) { Write-Warning 'No affected endpoints were found.'; return }
    # Export-Csv takes its columns from the first row, so gather every column first.
    $columns = @($rows | ForEach-Object { $_.PSObject.Properties.Name } | Select-Object -Unique)
    $rows | Select-Object $columns | Export-Csv -LiteralPath $Path -NoTypeInformation -Encoding UTF8
    Get-Item -LiteralPath $Path
}

function Get-A1CompensatingControlTemplate {
    <# .SYNOPSIS Starting wording for a compensating-control comment. Edit the bracketed parts. #>
    param([ValidateSet('NetworkBlock', 'FeatureDisabled', 'AccessRestricted', 'RiskAccepted')][string]$Type)
    $templates = [ordered]@{
        NetworkBlock     = 'Network access to [product] is blocked by [firewall rule or policy]. Owner: [name]. Review by: [date].'
        FeatureDisabled  = 'The affected feature of [product] is disabled by [setting or policy]. Owner: [name]. Review by: [date].'
        AccessRestricted = 'Use of [product] is limited to [group] through [control]. Owner: [name]. Review by: [date].'
        RiskAccepted     = 'Risk accepted by [approver] because [reason]. Review by: [date].'
    }
    if ($Type) { return $templates[$Type] }
    foreach ($key in $templates.Keys) { [pscustomobject]@{ Type = $key; Comment = $templates[$key] } }
}

function New-A1PackageDeploymentAction {
<#
.SYNOPSIS
Build a "deploy software" action for Start-A1Automation or New-A1AutomationSchedule. Sends nothing.
.EXAMPLE
$a = New-A1PackageDeploymentAction -Package @{ 'Google_Google_Chrome_1570243626751_builtin' = '126.0.6478.115' } -DisplayName 'Deploy Chrome'
Start-A1Automation -Name 'Chrome' -RetryMinutes 1440 -Actions @($a) -Endpoints @(@{ id = $id; type = 'Endpoint' })
#>
    param([Parameter(Mandatory)][hashtable]$Package, [Parameter(Mandatory)][string]$DisplayName, [switch]$AutoReboot)
    @{
        name        = $DisplayName
        template_id = 'deploy_package'
        params      = @{
            display_summary = $DisplayName
            packages        = @($Package.Keys | ForEach-Object { @{ $_ = $Package[$_] } })
            reboot_options  = @{ auto_reboot = $(if ($AutoReboot) { 'yes' } else { 'no' }) }
        }
    }
}
