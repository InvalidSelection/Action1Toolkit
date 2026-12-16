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
