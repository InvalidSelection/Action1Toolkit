# Generated from the Action1 OpenAPI specification.

function Get-A1EndpointStatus {
<#
.SYNOPSIS
Action1 API: GET /endpoints/status/{orgId}
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/status/{orgId}'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations
    }
}

function Get-A1AgentInstaller {
<#
.SYNOPSIS
Action1 API: GET /endpoints/agent-installation/{orgId}/{installType}
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$InstallType,
        [switch]$AllOrganizations,
        [string]$OutFile,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/agent-installation/{orgId}/{installType}'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ installType = $InstallType } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -OutFile $OutFile
    }
}

function Get-A1Endpoint {
<#
.SYNOPSIS
Action1 API: GET /endpoints/managed/{orgId}; GET /endpoints/managed/{orgId}/{endpointId}
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$EndpointId,
        [Parameter(ParameterSetName='List')][Nullable[int]]$Limit,
        [Parameter(ParameterSetName='List')][Nullable[int]]$From,
        [Parameter(ParameterSetName='List')][object]$Sortby,
        [Parameter(ParameterSetName='List')][object]$Filter,
        [Parameter(ParameterSetName='List')][object]$Fields,
        [Parameter(ParameterSetName='List')][object]$Status,
        [Parameter(ParameterSetName='List')][object]$OnlineStatus,
        [Parameter(ParameterSetName='List')][object]$UpdateStatus,
        [Parameter(ParameterSetName='List')][object]$VulnerabilityStatus,
        [Parameter(ParameterSetName='List')][object]$RebootRequired,
        [Parameter(ParameterSetName='List')][object]$Os,
        [Parameter(ParameterSetName='List')][object]$ResetCache,
        [Parameter(ParameterSetName='List')][switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/managed/{orgId}'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/endpoints/managed/{orgId}/{endpointId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ endpointId = $EndpointId } -QueryValues @{ 'limit' = $Limit; 'from' = $From; 'sortby' = $Sortby; 'filter' = $Filter; 'fields' = $Fields; 'status' = $Status; 'online_status' = $OnlineStatus; 'update_status' = $UpdateStatus; 'vulnerability_status' = $VulnerabilityStatus; 'reboot_required' = $RebootRequired; 'os' = $Os; 'reset_cache' = $ResetCache } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Set-A1Endpoint {
<#
.SYNOPSIS
Action1 API: PATCH /endpoints/managed/{orgId}/{endpointId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$EndpointId,
        [object]$Comment,
        [object]$Name,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/managed/{orgId}/{endpointId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Comment')) { $fields['comment'] = $Comment }
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{ endpointId = $EndpointId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Remove-A1Endpoint {
<#
.SYNOPSIS
Action1 API: DELETE /endpoints/managed/{orgId}/{endpointId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$EndpointId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/managed/{orgId}/{endpointId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ endpointId = $EndpointId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Cmdlet $PSCmdlet
    }
}

function Move-A1Endpoint {
<#
.SYNOPSIS
Action1 API: POST /endpoints/managed/{orgId}/{endpointId}/move
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$EndpointId,
        [object]$TargetOrganizationId,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/managed/{orgId}/{endpointId}/move'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('TargetOrganizationId')) { $fields['target_organization_id'] = $TargetOrganizationId }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{ endpointId = $EndpointId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Get-A1MissingUpdate {
<#
.SYNOPSIS
Action1 API: GET /endpoints/managed/{orgId}/{endpointId}/missing-updates
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$EndpointId,
        [Nullable[int]]$Limit,
        [Nullable[int]]$From,
        [object]$Sortby,
        [object]$Filter,
        [object]$ApprovalStatus,
        [object]$SecuritySeverity,
        [switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/managed/{orgId}/{endpointId}/missing-updates'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ endpointId = $EndpointId } -QueryValues @{ 'limit' = $Limit; 'from' = $From; 'sortby' = $Sortby; 'filter' = $Filter; 'approval_status' = $ApprovalStatus; 'security_severity' = $SecuritySeverity } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Get-A1EndpointGroup {
<#
.SYNOPSIS
Action1 API: GET /endpoints/groups/{orgId}; GET /endpoints/groups/{orgId}/{groupId}
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$GroupId,
        [Parameter(ParameterSetName='List')][object]$Filter,
        [Parameter(ParameterSetName='List')][object]$Sortby,
        [Parameter(ParameterSetName='List')][Nullable[int]]$From,
        [Parameter(ParameterSetName='List')][Nullable[int]]$Limit,
        [Parameter(ParameterSetName='List')][switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/groups/{orgId}'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/endpoints/groups/{orgId}/{groupId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ groupId = $GroupId } -QueryValues @{ 'filter' = $Filter; 'sortby' = $Sortby; 'from' = $From; 'limit' = $Limit } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function New-A1EndpointGroup {
<#
.SYNOPSIS
Action1 API: POST /endpoints/groups/{orgId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [object]$Name,
        [object]$Description,
        [object]$IncludeFilter,
        [object]$ExcludeFilter,
        [object]$IncludeFilterLogic,
        [object]$ExcludeFilterLogic,
        [object]$UptimeAlerts,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/groups/{orgId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Description')) { $fields['description'] = $Description }
        if ($PSBoundParameters.ContainsKey('IncludeFilter')) { $fields['include_filter'] = $IncludeFilter }
        if ($PSBoundParameters.ContainsKey('ExcludeFilter')) { $fields['exclude_filter'] = $ExcludeFilter }
        if ($PSBoundParameters.ContainsKey('IncludeFilterLogic')) { $fields['include_filter_logic'] = $IncludeFilterLogic }
        if ($PSBoundParameters.ContainsKey('ExcludeFilterLogic')) { $fields['exclude_filter_logic'] = $ExcludeFilterLogic }
        if ($PSBoundParameters.ContainsKey('UptimeAlerts')) { $fields['uptime_alerts'] = $UptimeAlerts }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Set-A1EndpointGroup {
<#
.SYNOPSIS
Action1 API: PATCH /endpoints/groups/{orgId}/{groupId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$GroupId,
        [object]$Name,
        [object]$Description,
        [object]$IncludeFilter,
        [object]$ExcludeFilter,
        [object]$IncludeFilterLogic,
        [object]$ExcludeFilterLogic,
        [object]$UptimeAlerts,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/groups/{orgId}/{groupId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Description')) { $fields['description'] = $Description }
        if ($PSBoundParameters.ContainsKey('IncludeFilter')) { $fields['include_filter'] = $IncludeFilter }
        if ($PSBoundParameters.ContainsKey('ExcludeFilter')) { $fields['exclude_filter'] = $ExcludeFilter }
        if ($PSBoundParameters.ContainsKey('IncludeFilterLogic')) { $fields['include_filter_logic'] = $IncludeFilterLogic }
        if ($PSBoundParameters.ContainsKey('ExcludeFilterLogic')) { $fields['exclude_filter_logic'] = $ExcludeFilterLogic }
        if ($PSBoundParameters.ContainsKey('UptimeAlerts')) { $fields['uptime_alerts'] = $UptimeAlerts }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{ groupId = $GroupId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Remove-A1EndpointGroup {
<#
.SYNOPSIS
Action1 API: DELETE /endpoints/groups/{orgId}/{groupId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$GroupId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/groups/{orgId}/{groupId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ groupId = $GroupId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Cmdlet $PSCmdlet
    }
}

function Get-A1EndpointGroupMember {
<#
.SYNOPSIS
Action1 API: GET /endpoints/groups/{orgId}/{groupId}/contents
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$GroupId,
        [Nullable[int]]$Limit,
        [Nullable[int]]$From,
        [object]$Sortby,
        [object]$Filter,
        [object]$Fields,
        [object]$Status,
        [object]$OnlineStatus,
        [object]$UpdateStatus,
        [object]$VulnerabilityStatus,
        [object]$RebootRequired,
        [object]$Os,
        [switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/groups/{orgId}/{groupId}/contents'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ groupId = $GroupId } -QueryValues @{ 'limit' = $Limit; 'from' = $From; 'sortby' = $Sortby; 'filter' = $Filter; 'fields' = $Fields; 'status' = $Status; 'online_status' = $OnlineStatus; 'update_status' = $UpdateStatus; 'vulnerability_status' = $VulnerabilityStatus; 'reboot_required' = $RebootRequired; 'os' = $Os } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Update-A1EndpointGroupMember {
<#
.SYNOPSIS
Action1 API: POST /endpoints/groups/{orgId}/{groupId}/contents
.DESCRIPTION
Pass the request payload with -Body (hashtable, object or array).
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$GroupId,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/groups/{orgId}/{groupId}/contents'
        $payload = $Body
        Invoke-A1Operation -Method POST -Path $path -PathValues @{ groupId = $GroupId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function New-A1RemoteSession {
<#
.SYNOPSIS
Action1 API: POST /endpoints/managed/{orgId}/{endpointId}/remote-sessions
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$EndpointId,
        [object]$ConnectionType,
        [object]$CurrentIp,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/managed/{orgId}/{endpointId}/remote-sessions'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('ConnectionType')) { $fields['connection_type'] = $ConnectionType }
        if ($PSBoundParameters.ContainsKey('CurrentIp')) { $fields['current_ip'] = $CurrentIp }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{ endpointId = $EndpointId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Get-A1RemoteSession {
<#
.SYNOPSIS
Action1 API: GET /endpoints/managed/{orgId}/{endpointId}/remote-sessions/{sessionId}
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$EndpointId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$SessionId,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/managed/{orgId}/{endpointId}/remote-sessions/{sessionId}'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ endpointId = $EndpointId; sessionId = $SessionId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations
    }
}

function Set-A1RemoteSession {
<#
.SYNOPSIS
Action1 API: PATCH /endpoints/managed/{orgId}/{endpointId}/remote-sessions/{sessionId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$EndpointId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$SessionId,
        [object]$CurrentMonitor,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/managed/{orgId}/{endpointId}/remote-sessions/{sessionId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('CurrentMonitor')) { $fields['current_monitor'] = $CurrentMonitor }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{ endpointId = $EndpointId; sessionId = $SessionId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Get-A1AgentDeployment {
<#
.SYNOPSIS
Action1 API: GET /endpoints/agent-deployment/{orgId}
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/agent-deployment/{orgId}'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations
    }
}

function Set-A1AgentDeployment {
<#
.SYNOPSIS
Action1 API: PATCH /endpoints/agent-deployment/{orgId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [object]$AdDomain,
        [object]$DomainName,
        [object]$ExcludeDCs,
        [object]$ExcludeWorkstations,
        [object]$ExcludeServers,
        [object]$ExcludeComputerListEnabled,
        [object]$ExcludeComputerList,
        [object]$ComputerList,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/agent-deployment/{orgId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('AdDomain')) { $fields['ad_domain'] = $AdDomain }
        if ($PSBoundParameters.ContainsKey('DomainName')) { $fields['domain_name'] = $DomainName }
        if ($PSBoundParameters.ContainsKey('ExcludeDCs')) { $fields['exclude_DCs'] = $ExcludeDCs }
        if ($PSBoundParameters.ContainsKey('ExcludeWorkstations')) { $fields['exclude_workstations'] = $ExcludeWorkstations }
        if ($PSBoundParameters.ContainsKey('ExcludeServers')) { $fields['exclude_servers'] = $ExcludeServers }
        if ($PSBoundParameters.ContainsKey('ExcludeComputerListEnabled')) { $fields['exclude_computer_list_enabled'] = $ExcludeComputerListEnabled }
        if ($PSBoundParameters.ContainsKey('ExcludeComputerList')) { $fields['exclude_computer_list'] = $ExcludeComputerList }
        if ($PSBoundParameters.ContainsKey('ComputerList')) { $fields['computer_list'] = $ComputerList }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Get-A1Deployer {
<#
.SYNOPSIS
Action1 API: GET /endpoints/deployers/{orgId}; GET /endpoints/deployers/{orgId}/{deployerId}
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$DeployerId,
        [Parameter(ParameterSetName='List')][object]$Status,
        [Parameter(ParameterSetName='List')][object]$Filter,
        [Parameter(ParameterSetName='List')][object]$Sortby,
        [Parameter(ParameterSetName='List')][Nullable[int]]$From,
        [Parameter(ParameterSetName='List')][Nullable[int]]$Limit,
        [Parameter(ParameterSetName='List')][object]$Os,
        [Parameter(ParameterSetName='List')][object]$InstalledSince,
        [Parameter(ParameterSetName='List')][switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/deployers/{orgId}'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/endpoints/deployers/{orgId}/{deployerId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ deployerId = $DeployerId } -QueryValues @{ 'status' = $Status; 'filter' = $Filter; 'sortby' = $Sortby; 'from' = $From; 'limit' = $Limit; 'os' = $Os; 'installed_since' = $InstalledSince } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Remove-A1Deployer {
<#
.SYNOPSIS
Action1 API: DELETE /endpoints/deployers/{orgId}/{deployerId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$DeployerId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/deployers/{orgId}/{deployerId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ deployerId = $DeployerId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Cmdlet $PSCmdlet
    }
}

function Get-A1DeployerInstaller {
<#
.SYNOPSIS
Action1 API: GET /endpoints/deployer-installation/{orgId}/windowsEXE
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [switch]$AllOrganizations,
        [string]$OutFile,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/endpoints/deployer-installation/{orgId}/windowsEXE'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -OutFile $OutFile
    }
}
