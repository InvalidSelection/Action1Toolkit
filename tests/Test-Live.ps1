<#
Calls the real Action1 API with a saved profile. Prints one line per call: command, outcome, count.
No record contents or credentials are printed.
Without -TestOrganizationId only GET requests are made. With it, an endpoint group is created,
changed, exported and deleted inside that organization. No endpoint is ever changed.
#>
param([string]$ProfileName = 'test', [string]$TestOrganizationId)
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '../Action1Toolkit/Action1Toolkit.psd1') -Force
$common = @{ ProfileName = $ProfileName }
$results = New-Object System.Collections.ArrayList
function Invoke-Check($Name, [scriptblock]$Block) {
    try { $out = @(& $Block 3>$null); $line = "PASS $Name ($($out.Count))" }
    catch { $line = "FAIL $Name $(("$_" -replace '\s+', ' '))"; $out = @() }
    if ($line.Length -gt 300) { $line = $line.Substring(0, 300) }
    $null = $results.Add($line); Write-Host $line
    $out
}
$null = Invoke-Check 'Test-A1Connection' { Test-A1Connection @common }
$orgs = @(Invoke-Check 'Get-A1Organization' { Get-A1Organization @common })
$org = if ($TestOrganizationId) { $TestOrganizationId } elseif ($orgs.Count) { $orgs[0].id }
$scoped = @{ ProfileName = $ProfileName; OrganizationId = $org }
foreach ($c in 'Get-A1Me', 'Get-A1Enterprise', 'Get-A1Subscription', 'Get-A1EnterpriseUsage', 'Get-A1OrganizationUsage', 'Get-A1Permission',
    'Get-A1Role', 'Get-A1User', 'Get-A1DataSource', 'Get-A1Script', 'Get-A1SettingTemplate', 'Get-A1Setting', 'Get-A1Report',
    'Get-A1ActionTemplate', 'Get-A1ReportSubscription', 'Get-A1AuditEvent') {
    $null = Invoke-Check $c { & $c @common }
}
foreach ($c in 'Get-A1EndpointStatus', 'Get-A1Endpoint', 'Get-A1EndpointGroup', 'Get-A1AgentDeployment', 'Get-A1Deployer',
    'Get-A1Package', 'Get-A1Update', 'Get-A1InstalledSoftware', 'Get-A1InstalledSoftwareError', 'Get-A1AutomationSchedule',
    'Get-A1AutomationInstance', 'Get-A1Vulnerability', 'Get-A1Log') {
    $null = Invoke-Check $c { & $c @scoped }
}
# Full paging, single-item reads, exports and cleanup previews. All of these are GETs.
function First($Items) { @($Items | Where-Object { $_ -and $_.PSObject.Properties['id'] })[0] }
$null = Invoke-Check 'Get-A1AuditEvent -All' { Get-A1AuditEvent @common -All }
$null = Invoke-Check 'Get-A1Package -All' { Get-A1Package @scoped -All }
$null = Invoke-Check 'Get-A1Endpoint -AllOrganizations' { Get-A1Endpoint @common -AllOrganizations -All }
$detail = @(
    @('Get-A1Endpoint', 'EndpointId', $scoped), @('Get-A1EndpointGroup', 'GroupId', $scoped), @('Get-A1Role', 'RoleId', $common),
    @('Get-A1User', 'UserId', $common), @('Get-A1Script', 'ScriptId', $common), @('Get-A1DataSource', 'DataSourceId', $common),
    @('Get-A1SettingTemplate', 'TemplateId', $common), @('Get-A1ActionTemplate', 'TemplateId', $common))
foreach ($d in $detail) {
    $command, $parameter, $base = $d
    $first = First (& $command @base 3>$null)
    if ($first) { $one = $base.Clone(); $one[$parameter] = $first.id; $null = Invoke-Check "$command by ID" { & $command @one } }
}
$endpoint = First (Get-A1Endpoint @scoped 3>$null)
if ($endpoint) {
    $null = Invoke-Check 'Get-A1MissingUpdate' { Get-A1MissingUpdate @scoped -EndpointId $endpoint.id }
    $null = Invoke-Check 'Get-A1EndpointSoftware' { Get-A1EndpointSoftware @scoped -EndpointId $endpoint.id }
}
$role = First (Get-A1Role @common 3>$null)
if ($role) { $null = Invoke-Check 'Get-A1RoleUser' { Get-A1RoleUser @common -RoleId $role.id } }
$user = First (Get-A1User @common 3>$null)
if ($user) { $null = Invoke-Check 'Get-A1UserRole' { Get-A1UserRole @common -UserId $user.id } }
$vulnerability = @(Get-A1Vulnerability @scoped 3>$null)[0]
if ($vulnerability) {
    $cve = if ($vulnerability.PSObject.Properties['cve_id']) { $vulnerability.cve_id } else { $vulnerability.id }
    $null = Invoke-Check 'Get-A1Vulnerability by CVE' { Get-A1Vulnerability @scoped -CveId $cve }
    $null = Invoke-Check 'Get-A1CveDescription' { Get-A1CveDescription @common -CveId $cve }
    $null = Invoke-Check 'Get-A1VulnerabilityEndpoint' { Get-A1VulnerabilityEndpoint @scoped -CveId $cve }
    $null = Invoke-Check 'Get-A1Remediation' { Get-A1Remediation @scoped -CveId $cve }
}
$temp = Join-Path ([IO.Path]::GetTempPath()) "a1live-$([guid]::NewGuid())"
$null = New-Item -ItemType Directory $temp
try {
    $null = Invoke-Check 'Export-A1Organization' { Export-A1Organization @common -Path "$temp\o.json" }
    $null = Invoke-Check 'Export-A1User' { Export-A1User @common -Path "$temp\u.json" }
    $null = Invoke-Check 'Export-A1UserRole' { Export-A1UserRole @common -Path "$temp\ur.json" }
    $null = Invoke-Check 'Export-A1Endpoint' { Export-A1Endpoint @scoped -Path "$temp\e.json" }
    $null = Invoke-Check 'Export-A1EndpointGroup' { Export-A1EndpointGroup @scoped -Path "$temp\g.json" }
    if ($vulnerability) { $null = Invoke-Check 'Export-A1VulnerabilityEndpoint' { Export-A1VulnerabilityEndpoint @scoped -CveId $cve -Path "$temp\v.csv" } }
    $null = Invoke-Check 'Export-A1AuditEvent' { Export-A1AuditEvent @common -OutFile "$temp\a.csv" }
}
finally { Remove-Item -Recurse -Force $temp }
$null = Invoke-Check 'Remove-A1DisconnectedEndpoint -WhatIf' { Remove-A1DisconnectedEndpoint @scoped -WhatIf }
$null = Invoke-Check 'Remove-A1DuplicateEndpoint -WhatIf' { Remove-A1DuplicateEndpoint @scoped -WhatIf }

if ($TestOrganizationId) {
    $name = "a1toolkit-test-$(Get-Date -Format yyyyMMddHHmmss)"
    $group = @(Invoke-Check 'New-A1EndpointGroup' { New-A1EndpointGroup @scoped -Name $name -IncludeFilter @(@{ field_name = 'name'; mode = 'include'; field_value = 'a1toolkit-none' }) -Confirm:$false })
    if ($group.Count) {
        $id = $group[0].id
        try {
            $null = Invoke-Check 'Set-A1EndpointGroup' { Set-A1EndpointGroup @scoped -GroupId $id -Description 'changed' -Confirm:$false }
            $null = Invoke-Check 'Get-A1EndpointGroup by ID' { Get-A1EndpointGroup @scoped -GroupId $id }
            $file = Join-Path ([IO.Path]::GetTempPath()) "$name.json"
            $null = Invoke-Check 'Export-A1EndpointGroup' { Export-A1EndpointGroup @scoped -Path $file }
            Remove-Item $file -ErrorAction SilentlyContinue
        }
        finally { $null = Invoke-Check 'Remove-A1EndpointGroup' { Remove-A1EndpointGroup @scoped -GroupId $id -Confirm:$false } }
    }
}
$failed = @($results | Where-Object { $_ -like 'FAIL*' }).Count
"$($results.Count - $failed) passed, $failed failed"
