# Generated from the Action1 OpenAPI specification.

function Get-A1Package {
<#
.SYNOPSIS
Action1 API: GET /software-repository/{orgId}; GET /software-repository/{orgId}/{packageId}
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$PackageId,
        [Parameter(ParameterSetName='List')][object]$Filter,
        [Parameter(ParameterSetName='List')][object]$Builtin,
        [Parameter(ParameterSetName='List')][object]$Custom,
        [Parameter(ParameterSetName='List')][object]$Sortby,
        [Parameter(ParameterSetName='List')][Nullable[int]]$From,
        [Parameter(ParameterSetName='List')][Nullable[int]]$Limit,
        [Parameter(ParameterSetName='List')][object]$MatchName,
        [Parameter(ParameterSetName='List')][object]$MatchVersion,
        [object]$Fields,
        [Parameter(ParameterSetName='List')][object]$Platform,
        [Parameter(ParameterSetName='List')][switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/software-repository/{orgId}'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/software-repository/{orgId}/{packageId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ packageId = $PackageId } -QueryValues @{ 'filter' = $Filter; 'builtin' = $Builtin; 'custom' = $Custom; 'sortby' = $Sortby; 'from' = $From; 'limit' = $Limit; 'match_name' = $MatchName; 'match_version' = $MatchVersion; 'fields' = $Fields; 'platform' = $Platform } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function New-A1Package {
<#
.SYNOPSIS
Action1 API: POST /software-repository/{orgId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [object]$Name,
        [object]$Vendor,
        [object]$Description,
        [object]$InternalNotes,
        [object]$Platform,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/software-repository/{orgId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Vendor')) { $fields['vendor'] = $Vendor }
        if ($PSBoundParameters.ContainsKey('Description')) { $fields['description'] = $Description }
        if ($PSBoundParameters.ContainsKey('InternalNotes')) { $fields['internal_notes'] = $InternalNotes }
        if ($PSBoundParameters.ContainsKey('Platform')) { $fields['platform'] = $Platform }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Set-A1Package {
<#
.SYNOPSIS
Action1 API: PATCH /software-repository/{orgId}/{packageId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$PackageId,
        [object]$Name,
        [object]$Vendor,
        [object]$Description,
        [object]$InternalNotes,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/software-repository/{orgId}/{packageId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Name')) { $fields['name'] = $Name }
        if ($PSBoundParameters.ContainsKey('Vendor')) { $fields['vendor'] = $Vendor }
        if ($PSBoundParameters.ContainsKey('Description')) { $fields['description'] = $Description }
        if ($PSBoundParameters.ContainsKey('InternalNotes')) { $fields['internal_notes'] = $InternalNotes }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{ packageId = $PackageId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Remove-A1Package {
<#
.SYNOPSIS
Action1 API: DELETE /software-repository/{orgId}/{packageId}
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$PackageId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/software-repository/{orgId}/{packageId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ packageId = $PackageId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Cmdlet $PSCmdlet
    }
}

function Copy-A1Package {
<#
.SYNOPSIS
Action1 API: POST /software-repository/{orgId}/{packageId}/clone
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$PackageId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/software-repository/{orgId}/{packageId}/clone'
        Invoke-A1Operation -Method POST -Path $path -PathValues @{ packageId = $PackageId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Cmdlet $PSCmdlet
    }
}

function New-A1PackageVersion {
<#
.SYNOPSIS
Action1 API: POST /software-repository/{orgId}/{packageId}/versions
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$PackageId,
        [object]$Version,
        [object]$AppNameMatch,
        [object]$Notes,
        [object]$ReleaseDate,
        [object]$UpdateType,
        [object]$SecuritySeverity,
        [object]$SecurityCVE,
        [object]$EULAText,
        [object]$EULAAccepted,
        [object]$ApprovalStatus,
        [object]$ScopedApprovals,
        [object]$SilentInstallSwitches,
        [object]$SuccessExitCodes,
        [object]$MinimumRequiredAgentVersion,
        [object]$AdditionalActions,
        [object]$OS,
        [object]$UninstallAppNameMatch,
        [object]$FileName,
        [object]$InstallType,
        [object]$SilentUninstallSwitches,
        [object]$RebootExitCodes,
        [object]$AllowX86X64OnArm,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/software-repository/{orgId}/{packageId}/versions'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Version')) { $fields['version'] = $Version }
        if ($PSBoundParameters.ContainsKey('AppNameMatch')) { $fields['app_name_match'] = $AppNameMatch }
        if ($PSBoundParameters.ContainsKey('Notes')) { $fields['notes'] = $Notes }
        if ($PSBoundParameters.ContainsKey('ReleaseDate')) { $fields['release_date'] = $ReleaseDate }
        if ($PSBoundParameters.ContainsKey('UpdateType')) { $fields['update_type'] = $UpdateType }
        if ($PSBoundParameters.ContainsKey('SecuritySeverity')) { $fields['security_severity'] = $SecuritySeverity }
        if ($PSBoundParameters.ContainsKey('SecurityCVE')) { $fields['security_CVE'] = $SecurityCVE }
        if ($PSBoundParameters.ContainsKey('EULAText')) { $fields['EULA_text'] = $EULAText }
        if ($PSBoundParameters.ContainsKey('EULAAccepted')) { $fields['EULA_accepted'] = $EULAAccepted }
        if ($PSBoundParameters.ContainsKey('ApprovalStatus')) { $fields['approval_status'] = $ApprovalStatus }
        if ($PSBoundParameters.ContainsKey('ScopedApprovals')) { $fields['scoped_approvals'] = $ScopedApprovals }
        if ($PSBoundParameters.ContainsKey('SilentInstallSwitches')) { $fields['silent_install_switches'] = $SilentInstallSwitches }
        if ($PSBoundParameters.ContainsKey('SuccessExitCodes')) { $fields['success_exit_codes'] = $SuccessExitCodes }
        if ($PSBoundParameters.ContainsKey('MinimumRequiredAgentVersion')) { $fields['minimum_required_agent_version'] = $MinimumRequiredAgentVersion }
        if ($PSBoundParameters.ContainsKey('AdditionalActions')) { $fields['additional_actions'] = $AdditionalActions }
        if ($PSBoundParameters.ContainsKey('OS')) { $fields['OS'] = $OS }
        if ($PSBoundParameters.ContainsKey('UninstallAppNameMatch')) { $fields['uninstall_app_name_match'] = $UninstallAppNameMatch }
        if ($PSBoundParameters.ContainsKey('FileName')) { $fields['file_name'] = $FileName }
        if ($PSBoundParameters.ContainsKey('InstallType')) { $fields['install_type'] = $InstallType }
        if ($PSBoundParameters.ContainsKey('SilentUninstallSwitches')) { $fields['silent_uninstall_switches'] = $SilentUninstallSwitches }
        if ($PSBoundParameters.ContainsKey('RebootExitCodes')) { $fields['reboot_exit_codes'] = $RebootExitCodes }
        if ($PSBoundParameters.ContainsKey('AllowX86X64OnArm')) { $fields['allow_x86_x64_on_arm'] = $AllowX86X64OnArm }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method POST -Path $path -PathValues @{ packageId = $PackageId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Get-A1PackageVersion {
<#
.SYNOPSIS
Action1 API: GET /software-repository/{orgId}/{packageId}/versions/{versionId}
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$PackageId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$VersionId,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/software-repository/{orgId}/{packageId}/versions/{versionId}'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ packageId = $PackageId; versionId = $VersionId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations
    }
}

function Set-A1PackageVersion {
<#
.SYNOPSIS
Action1 API: PATCH /software-repository/{orgId}/{packageId}/versions/{versionId}
.DESCRIPTION
Body properties can be passed as parameters or through -Body.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$PackageId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$VersionId,
        [object]$Version,
        [object]$AppNameMatch,
        [object]$Notes,
        [object]$ReleaseDate,
        [object]$UpdateType,
        [object]$SecuritySeverity,
        [object]$SecurityCVE,
        [object]$EULAText,
        [object]$EULAAccepted,
        [object]$ApprovalStatus,
        [object]$ScopedApprovals,
        [object]$SilentInstallSwitches,
        [object]$SuccessExitCodes,
        [object]$MinimumRequiredAgentVersion,
        [object]$AdditionalActions,
        [object]$OS,
        [object]$UninstallAppNameMatch,
        [object]$FileName,
        [object]$InstallType,
        [object]$SilentUninstallSwitches,
        [object]$RebootExitCodes,
        [object]$AllowX86X64OnArm,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/software-repository/{orgId}/{packageId}/versions/{versionId}'
        $fields = @{}
        if ($PSBoundParameters.ContainsKey('Version')) { $fields['version'] = $Version }
        if ($PSBoundParameters.ContainsKey('AppNameMatch')) { $fields['app_name_match'] = $AppNameMatch }
        if ($PSBoundParameters.ContainsKey('Notes')) { $fields['notes'] = $Notes }
        if ($PSBoundParameters.ContainsKey('ReleaseDate')) { $fields['release_date'] = $ReleaseDate }
        if ($PSBoundParameters.ContainsKey('UpdateType')) { $fields['update_type'] = $UpdateType }
        if ($PSBoundParameters.ContainsKey('SecuritySeverity')) { $fields['security_severity'] = $SecuritySeverity }
        if ($PSBoundParameters.ContainsKey('SecurityCVE')) { $fields['security_CVE'] = $SecurityCVE }
        if ($PSBoundParameters.ContainsKey('EULAText')) { $fields['EULA_text'] = $EULAText }
        if ($PSBoundParameters.ContainsKey('EULAAccepted')) { $fields['EULA_accepted'] = $EULAAccepted }
        if ($PSBoundParameters.ContainsKey('ApprovalStatus')) { $fields['approval_status'] = $ApprovalStatus }
        if ($PSBoundParameters.ContainsKey('ScopedApprovals')) { $fields['scoped_approvals'] = $ScopedApprovals }
        if ($PSBoundParameters.ContainsKey('SilentInstallSwitches')) { $fields['silent_install_switches'] = $SilentInstallSwitches }
        if ($PSBoundParameters.ContainsKey('SuccessExitCodes')) { $fields['success_exit_codes'] = $SuccessExitCodes }
        if ($PSBoundParameters.ContainsKey('MinimumRequiredAgentVersion')) { $fields['minimum_required_agent_version'] = $MinimumRequiredAgentVersion }
        if ($PSBoundParameters.ContainsKey('AdditionalActions')) { $fields['additional_actions'] = $AdditionalActions }
        if ($PSBoundParameters.ContainsKey('OS')) { $fields['OS'] = $OS }
        if ($PSBoundParameters.ContainsKey('UninstallAppNameMatch')) { $fields['uninstall_app_name_match'] = $UninstallAppNameMatch }
        if ($PSBoundParameters.ContainsKey('FileName')) { $fields['file_name'] = $FileName }
        if ($PSBoundParameters.ContainsKey('InstallType')) { $fields['install_type'] = $InstallType }
        if ($PSBoundParameters.ContainsKey('SilentUninstallSwitches')) { $fields['silent_uninstall_switches'] = $SilentUninstallSwitches }
        if ($PSBoundParameters.ContainsKey('RebootExitCodes')) { $fields['reboot_exit_codes'] = $RebootExitCodes }
        if ($PSBoundParameters.ContainsKey('AllowX86X64OnArm')) { $fields['allow_x86_x64_on_arm'] = $AllowX86X64OnArm }
        $payload = Merge-A1Body -Body $Body -Fields $fields
        Invoke-A1Operation -Method PATCH -Path $path -PathValues @{ packageId = $PackageId; versionId = $VersionId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Remove-A1PackageVersion {
<#
.SYNOPSIS
Action1 API: DELETE /software-repository/{orgId}/{packageId}/versions/{versionId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$PackageId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$VersionId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/software-repository/{orgId}/{packageId}/versions/{versionId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ packageId = $PackageId; versionId = $VersionId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Cmdlet $PSCmdlet
    }
}

function Remove-A1PackageAdditionalAction {
<#
.SYNOPSIS
Action1 API: DELETE /software-repository/{orgId}/{packageId}/versions/{versionId}/additional-actions/{actionId}
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$PackageId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$VersionId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$ActionId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/software-repository/{orgId}/{packageId}/versions/{versionId}/additional-actions/{actionId}'
        Invoke-A1Operation -Method DELETE -Path $path -PathValues @{ packageId = $PackageId; versionId = $VersionId; actionId = $ActionId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Cmdlet $PSCmdlet
    }
}

function Get-A1PackageMatchConflict {
<#
.SYNOPSIS
Action1 API: GET /software-repository/{orgId}/match-conflicts; GET /software-repository/{orgId}/{packageId}/match-conflicts
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$PackageId,
        [object]$AppNameMatch,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/software-repository/{orgId}/match-conflicts'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/software-repository/{orgId}/{packageId}/match-conflicts' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ packageId = $PackageId } -QueryValues @{ 'app_name_match' = $AppNameMatch } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations
    }
}

function Start-A1PackageUpload {
<#
.SYNOPSIS
Action1 API: POST /software-repository/{orgId}/{packageId}/versions/{versionId}/upload
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$PackageId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$VersionId,
        [Parameter(Mandatory)][object]$Platform,
        [hashtable]$Query,
        [string]$ProfileName,
        [Parameter(Mandatory)][long]$ContentLength
    )
    process {
        $path = '/software-repository/{orgId}/{packageId}/versions/{versionId}/upload'
        Invoke-A1Operation -Method POST -Path $path -PathValues @{ packageId = $PackageId; versionId = $VersionId } -QueryValues @{ 'platform' = $Platform } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Headers @{ 'X-Upload-Content-Type' = 'application/octet-stream'; 'X-Upload-Content-Length' = $ContentLength } -ReturnResponse -Cmdlet $PSCmdlet
    }
}

function Send-A1PackageUploadChunk {
<#
.SYNOPSIS
Action1 API: PUT /software-repository/{orgId}/{packageId}/versions/{versionId}/upload
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$PackageId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$VersionId,
        [Parameter(Mandatory)][object]$Platform,
        [Parameter(Mandatory)][object]$UploadId,
        [hashtable]$Query,
        [string]$ProfileName,
        [Parameter(Mandatory)][byte[]]$Bytes,
        [Parameter(Mandatory)][string]$ContentRange
    )
    process {
        $path = '/software-repository/{orgId}/{packageId}/versions/{versionId}/upload'
        Invoke-A1Operation -Method PUT -Path $path -PathValues @{ packageId = $PackageId; versionId = $VersionId } -QueryValues @{ 'platform' = $Platform; 'upload_id' = $UploadId } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -ContentBytes $Bytes -Headers @{ 'Content-Range' = $ContentRange } -ReturnResponse -Cmdlet $PSCmdlet
    }
}

function Get-A1Update {
<#
.SYNOPSIS
Action1 API: GET /updates/{orgId}; GET /updates/{orgId}/{packageId}
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding(DefaultParameterSetName='List')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)][string]$PackageId,
        [object]$Filter,
        [object]$Sortby,
        [Nullable[int]]$From,
        [Nullable[int]]$Limit,
        [object]$ApprovalStatus,
        [object]$Custom,
        [object]$Builtin,
        [object]$SecuritySeverity,
        [object]$Fields,
        [object]$OnlyLatest,
        [Parameter(ParameterSetName='List')][object]$UpdateSlaStartDay,
        [Parameter(ParameterSetName='List')][object]$UpdateSlaEndDay,
        [Parameter(ParameterSetName='List')][switch]$All,
        [switch]$AllOrganizations,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/updates/{orgId}'
        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '/updates/{orgId}/{packageId}' }
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ packageId = $PackageId } -QueryValues @{ 'filter' = $Filter; 'sortby' = $Sortby; 'from' = $From; 'limit' = $Limit; 'approval_status' = $ApprovalStatus; 'custom' = $Custom; 'builtin' = $Builtin; 'security_severity' = $SecuritySeverity; 'fields' = $Fields; 'only_latest' = $OnlyLatest; 'update_sla_start_day' = $UpdateSlaStartDay; 'update_sla_end_day' = $UpdateSlaEndDay } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Get-A1UpdateEndpoint {
<#
.SYNOPSIS
Action1 API: GET /updates/{orgId}/{packageId}/versions/{versionId}/endpoints
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)][string]$PackageId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$VersionId,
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
        $path = '/updates/{orgId}/{packageId}/versions/{versionId}/endpoints'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ packageId = $PackageId; versionId = $VersionId } -QueryValues @{ 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Set-A1UpdateApproval {
<#
.SYNOPSIS
Action1 API: POST /updates/{orgId}/approvals
.DESCRIPTION
Pass the request payload with -Body (hashtable, object or array).
.NOTES
Organization scope accepts 'all'.
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [object]$Body,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/updates/{orgId}/approvals'
        $payload = $Body
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Body $payload -Cmdlet $PSCmdlet
    }
}

function Get-A1InstalledSoftware {
<#
.SYNOPSIS
Action1 API: GET /installed-software/{orgId}/data
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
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
        $path = '/installed-software/{orgId}/data'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{ 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter; 'live_only' = $LiveOnly } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Update-A1InstalledSoftware {
<#
.SYNOPSIS
Action1 API: POST /installed-software/{orgId}/requery
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/installed-software/{orgId}/requery'
        Invoke-A1Operation -Method POST -Path $path -PathValues @{} -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Cmdlet $PSCmdlet
    }
}

function Get-A1InstalledSoftwareError {
<#
.SYNOPSIS
Action1 API: GET /installed-software/{orgId}/errors
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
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
        $path = '/installed-software/{orgId}/errors'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{} -QueryValues @{ 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Get-A1EndpointSoftware {
<#
.SYNOPSIS
Action1 API: GET /installed-software/{orgId}/data/{endpointId}
#>
    [CmdletBinding()]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$EndpointId,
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
        $path = '/installed-software/{orgId}/data/{endpointId}'
        Invoke-A1Operation -Method GET -Path $path -PathValues @{ endpointId = $EndpointId } -QueryValues @{ 'from' = $From; 'limit' = $Limit; 'sortby' = $Sortby; 'filter' = $Filter } -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -AllOrganizations:$AllOrganizations -All:$All
    }
}

function Update-A1EndpointSoftware {
<#
.SYNOPSIS
Action1 API: POST /installed-software/{orgId}/requery/{endpointId}
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='Medium')]
    param(
        [Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName, Position=0)][Alias('id')][string]$EndpointId,
        [hashtable]$Query,
        [string]$ProfileName
    )
    process {
        $path = '/installed-software/{orgId}/requery/{endpointId}'
        Invoke-A1Operation -Method POST -Path $path -PathValues @{ endpointId = $EndpointId } -QueryValues @{} -ExtraQuery $Query -ProfileName $ProfileName -OrganizationId $OrganizationId -Cmdlet $PSCmdlet
    }
}
