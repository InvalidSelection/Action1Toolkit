# Generated from the Action1 OpenAPI specification.

function Search-A1 {
<#
.SYNOPSIS
Action1 API: GET /search/{orgId}
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory)][object]$SearchText,
        [Nullable[int]]$Limit,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/search/{orgId}'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{ 'query' = $SearchText; 'limit' = $Limit } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations
    }
}

function Get-A1Report {
<#
.SYNOPSIS
Action1 API: GET /reports/all; GET /reports/all/{reportOrCategoryId}
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$ReportOrCategoryId,
        [Parameter(ParameterSetName='List')][object]$Subtree,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/reports/all'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/reports/all/{reportOrCategoryId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ reportOrCategoryId = $ReportOrCategoryId } -QueryValues @{ 'subtree' = $Subtree } -ExtraQuery $Query -ProfileName $ProfileName
    }
}

function New-A1CustomReport {
<#
.SYNOPSIS
Action1 API: POST /reports/all/custom
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [object]$Name,
        [object]$Description,
        [object]$DataSources,
        [object]$FilterSet,
        [object]$SimpleColumns,
        [object]$SummaryColumns,
        [object]$DrilldownColumns,
        [object]$ColumnAliases,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/reports/all/custom'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Description')) { $fields['description'] = $Description }
        if ($PSBoundParameters.ContainsKey('DataSources')) { $fields['data_sources'] = $DataSources }
        if ($PSBoundParameters.ContainsKey('FilterSet')) { $fields['filter_set'] = $FilterSet }
        if ($PSBoundParameters.ContainsKey('SimpleColumns')) { $fields['simple_columns'] = $SimpleColumns }
        if ($PSBoundParameters.ContainsKey('SummaryColumns')) { $fields['summary_columns'] = $SummaryColumns }
        if ($PSBoundParameters.ContainsKey('DrilldownColumns')) { $fields['drilldown_columns'] = $DrilldownColumns }
        if ($PSBoundParameters.ContainsKey('ColumnAliases')) { $fields['column_aliases'] = $ColumnAliases }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Set-A1CustomReport {
<#
.SYNOPSIS
Action1 API: PATCH /reports/all/custom/{reportId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$ReportId,
        [object]$Name,
        [object]$Description,
        [object]$DataSources,
        [object]$FilterSet,
        [object]$SimpleColumns,
        [object]$SummaryColumns,
        [object]$DrilldownColumns,
        [object]$ColumnAliases,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/reports/all/custom/{reportId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Description')) { $fields['description'] = $Description }
        if ($PSBoundParameters.ContainsKey('DataSources')) { $fields['data_sources'] = $DataSources }
        if ($PSBoundParameters.ContainsKey('FilterSet')) { $fields['filter_set'] = $FilterSet }
        if ($PSBoundParameters.ContainsKey('SimpleColumns')) { $fields['simple_columns'] = $SimpleColumns }
        if ($PSBoundParameters.ContainsKey('SummaryColumns')) { $fields['summary_columns'] = $SummaryColumns }
        if ($PSBoundParameters.ContainsKey('DrilldownColumns')) { $fields['drilldown_columns'] = $DrilldownColumns }
        if ($PSBoundParameters.ContainsKey('ColumnAliases')) { $fields['column_aliases'] = $ColumnAliases }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{ reportId = $ReportId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Remove-A1CustomReport {
<#
.SYNOPSIS
Action1 API: DELETE /reports/all/custom/{reportId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$ReportId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/reports/all/custom/{reportId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ reportId = $ReportId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Cmdlet $PSCmdlet
    }
}

function Get-A1ReportData {
<#
.SYNOPSIS
Action1 API: GET /reportdata/{orgId}/{reportId}/data
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$ReportId,
        [Nullable[int]]$From,
        [Nullable[int]]$Limit,
        [object]$Sortby,
        [object]$Filter,
        [object]$LiveOnly,
        [object]$Details,
        [object]$EndpointId,
        [switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/reportdata/{orgId}/{reportId}/data'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ reportId = $ReportId } -QueryValues @{ 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter; 'live_only' = $LiveOnly; 'details' = $Details; 'endpoint_id' = $EndpointId } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Get-A1ReportError {
<#
.SYNOPSIS
Action1 API: GET /reportdata/{orgId}/{reportId}/errors
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$ReportId,
        [Nullable[int]]$From,
        [Nullable[int]]$Limit,
        [object]$Sortby,
        [object]$Filter,
        [switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/reportdata/{orgId}/{reportId}/errors'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ reportId = $ReportId } -QueryValues @{ 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Export-A1ReportData {
<#
.SYNOPSIS
Action1 API: GET /reportdata/{orgId}/{reportId}/export
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$ReportId,
        [object]$Format,
        [Nullable[int]]$From,
        [Nullable[int]]$Limit,
        [object]$Sortby,
        [object]$Filter,
        [object]$LiveOnly,
        [switch]$All,
        [switch]$AllOrganizations,
        [string]$OutFile,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/reportdata/{orgId}/{reportId}/export'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ reportId = $ReportId } -QueryValues @{ 'format' = $Format; 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter; 'live_only' = $LiveOnly } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All -OutFile $OutFile
    }
}

function Update-A1ReportData {
<#
.SYNOPSIS
Action1 API: POST /reportdata/{orgId}/{reportId}/requery
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$ReportId,
        [object]$EndpointId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/reportdata/{orgId}/{reportId}/requery'
        Invoke-A1Operation -Method POST -Path $path -PathValues @{ reportId = $ReportId } -QueryValues @{ 'endpoint_id' = $EndpointId } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Cmdlet $PSCmdlet
    }
}

function Get-A1ReportDrilldown {
<#
.SYNOPSIS
Action1 API: GET /reportdata/{orgId}/{reportId}/data/{reportRowId}/drilldown
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$ReportId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$ReportRowId,
        [Nullable[int]]$From,
        [Nullable[int]]$Limit,
        [object]$Sortby,
        [object]$Filter,
        [object]$LiveOnly,
        [switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/reportdata/{orgId}/{reportId}/data/{reportRowId}/drilldown'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ reportId = $ReportId; reportRowId = $ReportRowId } -QueryValues @{ 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter; 'live_only' = $LiveOnly } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Export-A1ReportDrilldown {
<#
.SYNOPSIS
Action1 API: GET /reportdata/{orgId}/{reportId}/data/{reportRowId}/export
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$ReportId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$ReportRowId,
        [object]$Format,
        [switch]$AllOrganizations,
        [string]$OutFile,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/reportdata/{orgId}/{reportId}/data/{reportRowId}/export'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ reportId = $ReportId; reportRowId = $ReportRowId } -QueryValues @{ 'format' = $Format } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -OutFile $OutFile
    }
}

function Get-A1Log {
<#
.SYNOPSIS
Action1 API: GET /logs/{orgId}
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Nullable[int]]$From,
        [Nullable[int]]$Limit,
        [object]$Sortby,
        [object]$Level,
        [switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/logs/{orgId}'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{ 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'level' = $Level } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Get-A1AuditEvent {
<#
.SYNOPSIS
Action1 API: GET /audit/events; GET /audit/events/{id}
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$Id,
        [Parameter(ParameterSetName='List')][object]$Event,
        [Parameter(ParameterSetName='List')][object]$Timefrom,
        [Parameter(ParameterSetName='List')][object]$Timeto,
        [Parameter(ParameterSetName='List')][Nullable[int]]$From,
        [Parameter(ParameterSetName='List')][Nullable[int]]$Limit,
        [Parameter(ParameterSetName='List')][object]$Sortby,
        [Parameter(ParameterSetName='List')][object]$Filter,
        [Parameter(ParameterSetName='List')][object]$FromId,
        [Parameter(ParameterSetName='List')][switch]$All,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/audit/events'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/audit/events/{id}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ id = $Id } -QueryValues @{ 'event' = $Event; 'timefrom' = $Timefrom; 'timeto' = $Timeto; 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter; 'from_id' = $FromId } -ExtraQuery $Query -ProfileName $ProfileName -All:$All
    }
}

function Export-A1AuditEvent {
<#
.SYNOPSIS
Action1 API: GET /audit/export
#>
    [CmdletBinding()]
    param(
        [object]$Event,
        [object]$Timefrom,
        [object]$Timeto,
        [Nullable[int]]$From,
        [Nullable[int]]$Limit,
        [object]$Sortby,
        [object]$Filter,
        [object]$FromId,
        [object]$Format,
        [switch]$All,
        [string]$OutFile,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/audit/export'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{ 'event' = $Event; 'timefrom' = $Timefrom; 'timeto' = $Timeto; 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter; 'from_id' = $FromId; 'format' = $Format } -ExtraQuery $Query -ProfileName $ProfileName -All:$All -OutFile $OutFile
    }
}
