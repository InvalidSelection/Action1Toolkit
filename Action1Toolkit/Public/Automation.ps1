# Generated from the Action1 OpenAPI specification.

function Get-A1DataSource {
<#
.SYNOPSIS
Action1 API: GET /data-sources/all; GET /data-sources/all/{dataSourceId}
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$DataSourceId,
        [Parameter(ParameterSetName='List')][object]$Builtin,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/data-sources/all'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/data-sources/all/{dataSourceId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ dataSourceId = $DataSourceId } -QueryValues @{ 'builtin' = $Builtin } -ExtraQuery $Query -ProfileName $ProfileName
    }
}

function New-A1DataSource {
<#
.SYNOPSIS
Action1 API: POST /data-sources/all
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [object]$Name,
        [object]$Description,
        [object]$Language,
        [object]$ScriptText,
        [object]$Columns,
        [object]$Status,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/data-sources/all'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Description')) { $fields['description'] = $Description }
        if ($PSBoundParameters.ContainsKey('Language')) { $fields['language'] = $Language }
        if ($PSBoundParameters.ContainsKey('ScriptText')) { $fields['script_text'] = $ScriptText }
        if ($PSBoundParameters.ContainsKey('Columns')) { $fields['columns'] = $Columns }
        if ($PSBoundParameters.ContainsKey('Status')) { $fields['status'] = $Status }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Set-A1DataSource {
<#
.SYNOPSIS
Action1 API: PATCH /data-sources/all/{dataSourceId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$DataSourceId,
        [object]$Name,
        [object]$Description,
        [object]$Language,
        [object]$ScriptText,
        [object]$Columns,
        [object]$Status,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/data-sources/all/{dataSourceId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Description')) { $fields['description'] = $Description }
        if ($PSBoundParameters.ContainsKey('Language')) { $fields['language'] = $Language }
        if ($PSBoundParameters.ContainsKey('ScriptText')) { $fields['script_text'] = $ScriptText }
        if ($PSBoundParameters.ContainsKey('Columns')) { $fields['columns'] = $Columns }
        if ($PSBoundParameters.ContainsKey('Status')) { $fields['status'] = $Status }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{ dataSourceId = $DataSourceId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Remove-A1DataSource {
<#
.SYNOPSIS
Action1 API: DELETE /data-sources/all/{dataSourceId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$DataSourceId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/data-sources/all/{dataSourceId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ dataSourceId = $DataSourceId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Cmdlet $PSCmdlet
    }
}

function Get-A1Script {
<#
.SYNOPSIS
Action1 API: GET /scripts/all; GET /scripts/all/{scriptId}
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$ScriptId,
        [Parameter(ParameterSetName='List')][object]$Builtin,
        [Parameter(ParameterSetName='List')][object]$Platform,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/scripts/all'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/scripts/all/{scriptId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ scriptId = $ScriptId } -QueryValues @{ 'builtin' = $Builtin; 'platform' = $Platform } -ExtraQuery $Query -ProfileName $ProfileName
    }
}

function New-A1Script {
<#
.SYNOPSIS
Action1 API: POST /scripts/all
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [object]$Name,
        [object]$Description,
        [object]$Language,
        [object]$ScriptText,
        [object]$RebootExitCodes,
        [object]$Params,
        [object]$Platform,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/scripts/all'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Description')) { $fields['description'] = $Description }
        if ($PSBoundParameters.ContainsKey('Language')) { $fields['language'] = $Language }
        if ($PSBoundParameters.ContainsKey('ScriptText')) { $fields['script_text'] = $ScriptText }
        if ($PSBoundParameters.ContainsKey('RebootExitCodes')) { $fields['reboot_exit_codes'] = $RebootExitCodes }
        if ($PSBoundParameters.ContainsKey('Params')) { $fields['params'] = $Params }
        if ($PSBoundParameters.ContainsKey('Platform')) { $fields['platform'] = $Platform }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Set-A1Script {
<#
.SYNOPSIS
Action1 API: PATCH /scripts/all/{scriptId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$ScriptId,
        [object]$Name,
        [object]$Description,
        [object]$Language,
        [object]$ScriptText,
        [object]$RebootExitCodes,
        [object]$Params,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/scripts/all/{scriptId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Description')) { $fields['description'] = $Description }
        if ($PSBoundParameters.ContainsKey('Language')) { $fields['language'] = $Language }
        if ($PSBoundParameters.ContainsKey('ScriptText')) { $fields['script_text'] = $ScriptText }
        if ($PSBoundParameters.ContainsKey('RebootExitCodes')) { $fields['reboot_exit_codes'] = $RebootExitCodes }
        if ($PSBoundParameters.ContainsKey('Params')) { $fields['params'] = $Params }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{ scriptId = $ScriptId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Remove-A1Script {
<#
.SYNOPSIS
Action1 API: DELETE /scripts/all/{scriptId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$ScriptId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/scripts/all/{scriptId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ scriptId = $ScriptId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Cmdlet $PSCmdlet
    }
}

function Get-A1SettingTemplate {
<#
.SYNOPSIS
Action1 API: GET /setting-templates/all; GET /setting-templates/all/{templateId}
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$TemplateId,
        [Parameter(ParameterSetName='List')][object]$Filter,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/setting-templates/all'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/setting-templates/all/{templateId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ templateId = $TemplateId } -QueryValues @{ 'filter' = $Filter } -ExtraQuery $Query -ProfileName $ProfileName
    }
}

function Get-A1Setting {
<#
.SYNOPSIS
Action1 API: GET /settings/all; GET /settings/all/{settingId}
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$SettingId,
        [Parameter(ParameterSetName='List')][object]$Filter,
        [Parameter(ParameterSetName='List')][object]$Sortby,
        [Parameter(ParameterSetName='List')][Nullable[int]]$From,
        [Parameter(ParameterSetName='List')][Nullable[int]]$Limit,
        [Parameter(ParameterSetName='List')][object]$Category,
        [Parameter(ParameterSetName='List')][switch]$All,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/settings/all'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/settings/all/{settingId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ settingId = $SettingId } -QueryValues @{ 'filter' = $Filter; 'sortby' = $Sortby; 'from' = $From; 'limit' = $Limit; 'category' = $Category } -ExtraQuery $Query -ProfileName $ProfileName -All:$All
    }
}

function New-A1Setting {
<#
.SYNOPSIS
Action1 API: POST /settings/all
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [object]$Value,
        [object]$Scope,
        [object]$TemplateId,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/settings/all'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Value')) { $fields['value'] = $Value }
        if ($PSBoundParameters.ContainsKey('Scope')) { $fields['scope'] = $Scope }
        if ($PSBoundParameters.ContainsKey('TemplateId')) { $fields['template_id'] = $TemplateId }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Set-A1Setting {
<#
.SYNOPSIS
Action1 API: PATCH /settings/all/{settingId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$SettingId,
        [object]$Value,
        [object]$Scope,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/settings/all/{settingId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Value')) { $fields['value'] = $Value }
        if ($PSBoundParameters.ContainsKey('Scope')) { $fields['scope'] = $Scope }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{ settingId = $SettingId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Remove-A1Setting {
<#
.SYNOPSIS
Action1 API: DELETE /settings/all/{settingId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$SettingId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/settings/all/{settingId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ settingId = $SettingId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Cmdlet $PSCmdlet
    }
}

function Get-A1ActionTemplate {
<#
.SYNOPSIS
Action1 API: GET /automations/action-templates; GET /automations/action-templates/{templateId}
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$TemplateId,
        [Parameter(ParameterSetName='List')][object]$ApplicableTo,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/automations/action-templates'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/automations/action-templates/{templateId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ templateId = $TemplateId } -QueryValues @{ 'applicable_to' = $ApplicableTo } -ExtraQuery $Query -ProfileName $ProfileName
    }
}

function Get-A1AutomationSchedule {
<#
.SYNOPSIS
Action1 API: GET /automations/schedules/{orgId}; GET /automations/schedules/{orgId}/{automationId}
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$AutomationId,
        [Parameter(ParameterSetName='List')][Nullable[int]]$From,
        [Parameter(ParameterSetName='List')][Nullable[int]]$Limit,
        [Parameter(ParameterSetName='List')][object]$Sortby,
        [Parameter(ParameterSetName='List')][object]$Filter,
        [Parameter(ParameterSetName='List')][switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/automations/schedules/{orgId}'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/automations/schedules/{orgId}/{automationId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ automationId = $AutomationId } -QueryValues @{ 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function New-A1AutomationSchedule {
<#
.SYNOPSIS
Action1 API: POST /automations/schedules/{orgId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [object]$Name,
        [object]$RetryMinutes,
        [object]$Actions,
        [object]$Endpoints,
        [object]$Settings,
        [object]$SettingsTimezone,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/automations/schedules/{orgId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('RetryMinutes')) { $fields['retry_minutes'] = $RetryMinutes }
        if ($PSBoundParameters.ContainsKey('Actions')) { $fields['actions'] = $Actions }
        if ($PSBoundParameters.ContainsKey('Endpoints')) { $fields['endpoints'] = $Endpoints }
        if ($PSBoundParameters.ContainsKey('Settings')) { $fields['settings'] = $Settings }
        if ($PSBoundParameters.ContainsKey('SettingsTimezone')) { $fields['settings_timezone'] = $SettingsTimezone }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Set-A1AutomationSchedule {
<#
.SYNOPSIS
Action1 API: PATCH /automations/schedules/{orgId}/{automationId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$AutomationId,
        [object]$Name,
        [object]$RetryMinutes,
        [object]$Actions,
        [object]$Endpoints,
        [object]$Settings,
        [object]$SettingsTimezone,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/automations/schedules/{orgId}/{automationId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('RetryMinutes')) { $fields['retry_minutes'] = $RetryMinutes }
        if ($PSBoundParameters.ContainsKey('Actions')) { $fields['actions'] = $Actions }
        if ($PSBoundParameters.ContainsKey('Endpoints')) { $fields['endpoints'] = $Endpoints }
        if ($PSBoundParameters.ContainsKey('Settings')) { $fields['settings'] = $Settings }
        if ($PSBoundParameters.ContainsKey('SettingsTimezone')) { $fields['settings_timezone'] = $SettingsTimezone }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{ automationId = $AutomationId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Remove-A1AutomationSchedule {
<#
.SYNOPSIS
Action1 API: DELETE /automations/schedules/{orgId}/{automationId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$AutomationId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/automations/schedules/{orgId}/{automationId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ automationId = $AutomationId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Cmdlet $PSCmdlet
    }
}

function Get-A1AutomationDeploymentStatus {
<#
.SYNOPSIS
Action1 API: GET /automations/schedules/{orgId}/{automationId}/deployment-statuses
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$AutomationId,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/automations/schedules/{orgId}/{automationId}/deployment-statuses'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ automationId = $AutomationId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations
    }
}

function Remove-A1AutomationAction {
<#
.SYNOPSIS
Action1 API: DELETE /automations/schedules/{orgId}/{automationId}/actions/{actionId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$AutomationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$ActionId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/automations/schedules/{orgId}/{automationId}/actions/{actionId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ automationId = $AutomationId; actionId = $ActionId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Cmdlet $PSCmdlet
    }
}

function Get-A1AutomationInstance {
<#
.SYNOPSIS
Action1 API: GET /automations/instances/{orgId}; GET /automations/instances/{orgId}/{automationId}
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$AutomationId,
        [Parameter(ParameterSetName='List')][Nullable[int]]$From,
        [Parameter(ParameterSetName='List')][Nullable[int]]$Limit,
        [Parameter(ParameterSetName='List')][object]$Sortby,
        [Parameter(ParameterSetName='List')][object]$Filter,
        [Parameter(ParameterSetName='List')][object]$Status,
        [Parameter(ParameterSetName='List')][object]$Completed,
        [Parameter(ParameterSetName='List')][object]$EndpointId,
        [Parameter(ParameterSetName='List')][switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/automations/instances/{orgId}'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/automations/instances/{orgId}/{automationId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ automationId = $AutomationId } -QueryValues @{ 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter; 'status' = $Status; 'completed' = $Completed; 'endpoint_id' = $EndpointId } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Start-A1Automation {
<#
.SYNOPSIS
Action1 API: POST /automations/instances/{orgId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [object]$Name,
        [object]$RetryMinutes,
        [object]$Actions,
        [object]$Endpoints,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/automations/instances/{orgId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('RetryMinutes')) { $fields['retry_minutes'] = $RetryMinutes }
        if ($PSBoundParameters.ContainsKey('Actions')) { $fields['actions'] = $Actions }
        if ($PSBoundParameters.ContainsKey('Endpoints')) { $fields['endpoints'] = $Endpoints }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Get-A1AutomationResult {
<#
.SYNOPSIS
Action1 API: GET /automations/instances/{orgId}/{instanceId}/endpoint-results
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$InstanceId,
        [Nullable[int]]$From,
        [Nullable[int]]$Limit,
        [object]$Sortby,
        [object]$Filter,
        [object]$LastStatus,
        [switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/automations/instances/{orgId}/{instanceId}/endpoint-results'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ instanceId = $InstanceId } -QueryValues @{ 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter; 'last_status' = $LastStatus } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Get-A1AutomationResultDetail {
<#
.SYNOPSIS
Action1 API: GET /automations/instances/{orgId}/{instanceId}/endpoint-results/{endpointId}/details
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$InstanceId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$EndpointId,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/automations/instances/{orgId}/{instanceId}/endpoint-results/{endpointId}/details'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ instanceId = $InstanceId; endpointId = $EndpointId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations
    }
}

function Stop-A1Automation {
<#
.SYNOPSIS
Action1 API: POST /automations/instances/{orgId}/{instanceId}/stop
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$InstanceId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/automations/instances/{orgId}/{instanceId}/stop'
        Invoke-A1Operation -Method POST -Path $path -PathValues @{ instanceId = $InstanceId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Cmdlet $PSCmdlet
    }
}
