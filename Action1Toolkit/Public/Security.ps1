# Generated from the Action1 OpenAPI specification.

function Get-A1Role {
<#
.SYNOPSIS
Action1 API: GET /roles; GET /roles/{roleId}
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$RoleId,
        [Parameter(ParameterSetName='List')][Nullable[int]]$From,
        [Parameter(ParameterSetName='List')][Nullable[int]]$Limit,
        [Parameter(ParameterSetName='List')][object]$Sortby,
        [Parameter(ParameterSetName='List')][object]$Filter,
        [Parameter(ParameterSetName='List')][object]$Fields,
        [Parameter(ParameterSetName='List')][switch]$All,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/roles'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/roles/{roleId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ roleId = $RoleId } -QueryValues @{ 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter; 'fields' = $Fields } -ExtraQuery $Query -ProfileName $ProfileName -All:$All
    }
}

function New-A1Role {
<#
.SYNOPSIS
Action1 API: POST /roles
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [object]$Name,
        [object]$Description,
        [object]$ScopedPermissions,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/roles'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Description')) { $fields['description'] = $Description }
        if ($PSBoundParameters.ContainsKey('ScopedPermissions')) { $fields['scoped_permissions'] = $ScopedPermissions }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Set-A1Role {
<#
.SYNOPSIS
Action1 API: PATCH /roles/{roleId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$RoleId,
        [object]$Name,
        [object]$Description,
        [object]$ScopedPermissions,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/roles/{roleId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Description')) { $fields['description'] = $Description }
        if ($PSBoundParameters.ContainsKey('ScopedPermissions')) { $fields['scoped_permissions'] = $ScopedPermissions }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{ roleId = $RoleId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Remove-A1Role {
<#
.SYNOPSIS
Action1 API: DELETE /roles/{roleId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$RoleId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/roles/{roleId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ roleId = $RoleId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Cmdlet $PSCmdlet
    }
}

function Copy-A1Role {
<#
.SYNOPSIS
Action1 API: POST /roles/{roleId}/clone
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$RoleId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/roles/{roleId}/clone'
        Invoke-A1Operation -Method POST -Path $path -PathValues @{ roleId = $RoleId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Cmdlet $PSCmdlet
    }
}

function Get-A1RoleUser {
<#
.SYNOPSIS
Action1 API: GET /roles/{roleId}/users
#>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$RoleId,
        [Nullable[int]]$From,
        [Nullable[int]]$Limit,
        [object]$Sortby,
        [object]$Filter,
        [switch]$All,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/roles/{roleId}/users'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ roleId = $RoleId } -QueryValues @{ 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter } -ExtraQuery $Query -ProfileName $ProfileName -All:$All
    }
}

function Add-A1RoleUser {
<#
.SYNOPSIS
Action1 API: POST /roles/{roleId}/users/{userId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$RoleId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$UserId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/roles/{roleId}/users/{userId}'
        Invoke-A1Operation -Method POST -Path $path -PathValues @{ roleId = $RoleId; userId = $UserId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Cmdlet $PSCmdlet
    }
}

function Remove-A1RoleUser {
<#
.SYNOPSIS
Action1 API: DELETE /roles/{roleId}/users/{userId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$RoleId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$UserId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/roles/{roleId}/users/{userId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ roleId = $RoleId; userId = $UserId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Cmdlet $PSCmdlet
    }
}

function Get-A1Permission {
<#
.SYNOPSIS
Action1 API: GET /permissions
#>
    [CmdletBinding()]
    param(
        [Nullable[int]]$From,
        [Nullable[int]]$Limit,
        [object]$Sortby,
        [object]$Filter,
        [switch]$All,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/permissions'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{ 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter } -ExtraQuery $Query -ProfileName $ProfileName -All:$All
    }
}

function Get-A1User {
<#
.SYNOPSIS
Action1 API: GET /users; GET /users/{userId}
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$UserId,
        [Parameter(ParameterSetName='List')][Nullable[int]]$From,
        [Parameter(ParameterSetName='List')][Nullable[int]]$Limit,
        [Parameter(ParameterSetName='List')][object]$Filter,
        [Parameter(ParameterSetName='List')][object]$UserType,
        [Parameter(ParameterSetName='List')][switch]$All,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/users'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/users/{userId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ userId = $UserId } -QueryValues @{ 'from' = $From; 'limit' = $Limit; 'filter' = $Filter; 'user_type' = $UserType } -ExtraQuery $Query -ProfileName $ProfileName -All:$All
    }
}

function New-A1User {
<#
.SYNOPSIS
Action1 API: POST /users
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [object]$Email,
        [object]$FirstName,
        [object]$LastName,
        [object]$Phone,
        [object]$UserType,
        [object]$Timezone,
        [object]$Enabled,
        [object]$SessionTimeout,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/users'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Email')) { $fields['email'] = $Email }
        if ($PSBoundParameters.ContainsKey('FirstName')) { $fields['first_name'] = $FirstName }
        if ($PSBoundParameters.ContainsKey('LastName')) { $fields['last_name'] = $LastName }
        if ($PSBoundParameters.ContainsKey('Phone')) { $fields['phone'] = $Phone }
        if ($PSBoundParameters.ContainsKey('UserType')) { $fields['user_type'] = $UserType }
        if ($PSBoundParameters.ContainsKey('Timezone')) { $fields['timezone'] = $Timezone }
        if ($PSBoundParameters.ContainsKey('Enabled')) { $fields['enabled'] = $Enabled }
        if ($PSBoundParameters.ContainsKey('SessionTimeout')) { $fields['session_timeout'] = $SessionTimeout }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Set-A1User {
<#
.SYNOPSIS
Action1 API: PATCH /users/{userId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$UserId,
        [object]$Email,
        [object]$FirstName,
        [object]$LastName,
        [object]$Phone,
        [object]$Timezone,
        [object]$Enabled,
        [object]$SessionTimeout,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/users/{userId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Email')) { $fields['email'] = $Email }
        if ($PSBoundParameters.ContainsKey('FirstName')) { $fields['first_name'] = $FirstName }
        if ($PSBoundParameters.ContainsKey('LastName')) { $fields['last_name'] = $LastName }
        if ($PSBoundParameters.ContainsKey('Phone')) { $fields['phone'] = $Phone }
        if ($PSBoundParameters.ContainsKey('Timezone')) { $fields['timezone'] = $Timezone }
        if ($PSBoundParameters.ContainsKey('Enabled')) { $fields['enabled'] = $Enabled }
        if ($PSBoundParameters.ContainsKey('SessionTimeout')) { $fields['session_timeout'] = $SessionTimeout }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{ userId = $UserId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Body $payload -Cmdlet $PSCmdlet
    }
}

function Remove-A1User {
<#
.SYNOPSIS
Action1 API: DELETE /users/{userId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$UserId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/users/{userId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ userId = $UserId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -Cmdlet $PSCmdlet
    }
}

function Get-A1UserRole {
<#
.SYNOPSIS
Action1 API: GET /users/{userId}/roles
#>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$UserId,
        [Nullable[int]]$From,
        [Nullable[int]]$Limit,
        [switch]$All,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/users/{userId}/roles'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ userId = $UserId } -QueryValues @{ 'from' = $From; 'limit' = $Limit } -ExtraQuery $Query -ProfileName $ProfileName -All:$All
    }
}

function Get-A1Vulnerability {
<#
.SYNOPSIS
Action1 API: GET /vulnerabilities/{orgId}; GET /vulnerabilities/{orgId}/{cveId}
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$CveId,
        [Parameter(ParameterSetName='List')][object]$PublishedDateStart,
        [Parameter(ParameterSetName='List')][object]$PublishedDateEnd,
        [Parameter(ParameterSetName='List')][object]$RemediationRequiredStartDay,
        [Parameter(ParameterSetName='List')][object]$RemediationRequiredEndDay,
        [Parameter(ParameterSetName='List')][object]$Score,
        [Parameter(ParameterSetName='List')][object]$RemediationStatus,
        [Parameter(ParameterSetName='List')][object]$EndpointId,
        [Parameter(ParameterSetName='List')][object]$CVEIDs,
        [Parameter(ParameterSetName='List')][Nullable[int]]$From,
        [Parameter(ParameterSetName='List')][Nullable[int]]$Limit,
        [Parameter(ParameterSetName='List')][object]$Sortby,
        [Parameter(ParameterSetName='List')][object]$Filter,
        [Parameter(ParameterSetName='List')][object]$ResetCache,
        [Parameter(ParameterSetName='List')][switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/vulnerabilities/{orgId}'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/vulnerabilities/{orgId}/{cveId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ cveId = $CveId } -QueryValues @{ 'published_date_start' = $PublishedDateStart; 'published_date_end' = $PublishedDateEnd; 'remediation_required_start_day' = $RemediationRequiredStartDay; 'remediation_required_end_day' = $RemediationRequiredEndDay; 'score' = $Score; 'remediation_status' = $RemediationStatus; 'endpoint_id' = $EndpointId; 'CVEIDs' = $CVEIDs; 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter; 'reset_cache' = $ResetCache } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Get-A1VulnerabilityEndpoint {
<#
.SYNOPSIS
Action1 API: GET /vulnerabilities/{orgId}/{cveId}/endpoints
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$CveId,
        [object]$ProductNames,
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
        $path = '/vulnerabilities/{orgId}/{cveId}/endpoints'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ cveId = $CveId } -QueryValues @{ 'product_names' = $ProductNames; 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Get-A1CveDescription {
<#
.SYNOPSIS
Action1 API: GET /CVE-descriptions/{cveId}
#>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$CveId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/CVE-descriptions/{cveId}'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ cveId = $CveId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName
    }
}

function Get-A1Remediation {
<#
.SYNOPSIS
Action1 API: GET /vulnerabilities/{orgId}/{cveId}/remediations
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$CveId,
        [object]$Filter,
        [object]$Sortby,
        [Nullable[int]]$From,
        [Nullable[int]]$Limit,
        [switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/vulnerabilities/{orgId}/{cveId}/remediations'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ cveId = $CveId } -QueryValues @{ 'filter' = $Filter; 'sortby' = $Sortby; 'from' = $From; 'limit' = $Limit } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function New-A1Remediation {
<#
.SYNOPSIS
Action1 API: POST /vulnerabilities/{orgId}/{cveId}/remediations
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$CveId,
        [object]$Comment,
        [object]$ProductName,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/vulnerabilities/{orgId}/{cveId}/remediations'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Comment')) { $fields['comment'] = $Comment }
        if ($PSBoundParameters.ContainsKey('ProductName')) { $fields['product_name'] = $ProductName }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{ cveId = $CveId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Set-A1Remediation {
<#
.SYNOPSIS
Action1 API: PATCH /vulnerabilities/{orgId}/{cveId}/remediations/{remediationId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$CveId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$RemediationId,
        [object]$Comment,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/vulnerabilities/{orgId}/{cveId}/remediations/{remediationId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Comment')) { $fields['comment'] = $Comment }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{ cveId = $CveId; remediationId = $RemediationId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Remove-A1Remediation {
<#
.SYNOPSIS
Action1 API: DELETE /vulnerabilities/{orgId}/{cveId}/remediations/{remediationId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$CveId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$RemediationId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/vulnerabilities/{orgId}/{cveId}/remediations/{remediationId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ cveId = $CveId; remediationId = $RemediationId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Cmdlet $PSCmdlet
    }
}
