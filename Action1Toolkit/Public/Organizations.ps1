# Generated from the Action1 OpenAPI specification.

function Get-A1Organization {
<#
.SYNOPSIS
Action1 API: GET /organizations
#>
    [CmdletBinding()]
    param(
        [object]$Admin,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/organizations'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{ 'admin' = $Admin } -ExtraQuery $Query -ProfileName $ProfileName
    }
}

function New-A1Organization {
<#
.SYNOPSIS
Action1 API: POST /organizations
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [object]$Name,
        [object]$Description,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/organizations'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Description')) { $fields['description'] = $Description }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Set-A1Organization {
<#
.SYNOPSIS
Action1 API: PATCH /organizations/{orgId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [object]$Name,
        [object]$Description,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/organizations/{orgId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Description')) { $fields['description'] = $Description }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Remove-A1Organization {
<#
.SYNOPSIS
Action1 API: DELETE /organizations/{orgId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/organizations/{orgId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Cmdlet $PSCmdlet
    }
}

function Get-A1Me {
<#
.SYNOPSIS
Action1 API: GET /me
#>
    [CmdletBinding()]
    param(
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/me'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName
    }
}

function Set-A1Me {
<#
.SYNOPSIS
Action1 API: PATCH /me
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [object]$Timezone,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/me'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Timezone')) { $fields['timezone'] = $Timezone }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Get-A1Subscription {
<#
.SYNOPSIS
Action1 API: GET /subscription/enterprise
#>
    [CmdletBinding()]
    param(
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/subscription/enterprise'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName
    }
}

function Start-A1SubscriptionTrial {
<#
.SYNOPSIS
Action1 API: POST /subscription/enterprise/trial
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [object]$EndpointCount,
        [object]$Comments,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/subscription/enterprise/trial'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('EndpointCount')) { $fields['endpoint_count'] = $EndpointCount }
        if ($PSBoundParameters.ContainsKey('Comments')) { $fields['comments'] = $Comments }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Request-A1SubscriptionQuote {
<#
.SYNOPSIS
Action1 API: POST /subscription/enterprise/quote
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [object]$EndpointCount,
        [object]$Comments,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/subscription/enterprise/quote'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('EndpointCount')) { $fields['endpoint_count'] = $EndpointCount }
        if ($PSBoundParameters.ContainsKey('Comments')) { $fields['comments'] = $Comments }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Get-A1EnterpriseUsage {
<#
.SYNOPSIS
Action1 API: GET /subscription/usage/enterprise
#>
    [CmdletBinding()]
    param(
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/subscription/usage/enterprise'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName
    }
}

function Get-A1OrganizationUsage {
<#
.SYNOPSIS
Action1 API: GET /subscription/usage/organizations; GET /subscription/usage/organizations/{orgId}
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/subscription/usage/organizations'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/subscription/usage/organizations/{orgId}' }
        if ($OrganizationId) { $path = '/subscription/usage/organizations/{orgId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId
    }
}

function Get-A1Enterprise {
<#
.SYNOPSIS
Action1 API: GET /enterprise
#>
    [CmdletBinding()]
    param(
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/enterprise'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName
    }
}

function Set-A1Enterprise {
<#
.SYNOPSIS
Action1 API: PATCH /enterprise
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [object]$Name,
        [object]$Description,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/enterprise'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Description')) { $fields['description'] = $Description }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Request-A1EnterpriseClosure {
<#
.SYNOPSIS
Action1 API: POST /enterprise/request-closure
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [object]$Reason,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/enterprise/request-closure'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Reason')) { $fields['reason'] = $Reason }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Undo-A1EnterpriseClosure {
<#
.SYNOPSIS
Action1 API: POST /enterprise/revoke-closure
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [object]$Reason,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/enterprise/revoke-closure'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Reason')) { $fields['reason'] = $Reason }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Get-A1ReportSubscription {
<#
.SYNOPSIS
Action1 API: GET /me/report-subscriptions
#>
    [CmdletBinding()]
    param(
        [Nullable[int]]$From,
        [Nullable[int]]$Limit,
        [switch]$All,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/me/report-subscriptions'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{ 'from' = $From; 'limit' = $Limit } -ExtraQuery $Query -ProfileName $ProfileName -All:$All
    }
}

function New-A1ReportSubscription {
<#
.SYNOPSIS
Action1 API: POST /me/report-subscriptions
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [object]$Name,
        [object]$ReportId,
        [object]$Schedule,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/me/report-subscriptions'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('ReportId')) { $fields['report_id'] = $ReportId }
        if ($PSBoundParameters.ContainsKey('Schedule')) { $fields['schedule'] = $Schedule }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Set-A1ReportSubscription {
<#
.SYNOPSIS
Action1 API: PATCH /me/report-subscriptions/{subscriptionId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$SubscriptionId,
        [object]$Name,
        [object]$ReportId,
        [object]$Schedule,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/me/report-subscriptions/{subscriptionId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('ReportId')) { $fields['report_id'] = $ReportId }
        if ($PSBoundParameters.ContainsKey('Schedule')) { $fields['schedule'] = $Schedule }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{ subscriptionId = $SubscriptionId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Remove-A1ReportSubscription {
<#
.SYNOPSIS
Action1 API: DELETE /me/report-subscriptions/{subscriptionId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$SubscriptionId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/me/report-subscriptions/{subscriptionId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ subscriptionId = $SubscriptionId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Cmdlet $PSCmdlet
    }
}
