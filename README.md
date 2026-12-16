# Action1Toolkit

PowerShell module for the [Action1](https://www.action1.com) REST API (3.0). It covers all 140 operations in the published specification, plus the OAuth token call, which is automatic. It works with Windows PowerShell 5.1 and PowerShell 7.

This is an independent module, not Action1's official [PSAction1](https://github.com/Action1Corp/PSAction1).

## Setup

```powershell
Import-Module .\Action1Toolkit\Action1Toolkit.psd1
Set-A1Profile -Name personal -Region NorthAmerica   # prompts for client ID and secret
Set-A1Profile -Name work -Region NorthAmerica -ReadOnly
Test-A1Connection -ProfileName work
```

Create the API credential in the Action1 console under API Credentials, with only the role it needs.

On Windows the secret is encrypted with DPAPI: only the same Windows user on the same computer can read it. Sessions signed in with an SSH key may not be able to use DPAPI. On macOS and Linux use `-UseSecretVault` with `Microsoft.PowerShell.SecretManagement`.

## MSP and multiple tenants

- One **profile** per Action1 account. Switch with `Use-A1Profile`, or pass `-ProfileName` to any command.
- `-OrganizationId` picks a client. `Set-A1DefaultOrganization` saves one. With several organizations and no default, commands stop and list them.
- `-AllOrganizations` on organization-scoped `Get-` and `Export-` style reads loops over every client and adds `OrganizationId` and `OrganizationName` to results. It costs one request per organization; Action1 advises staying under 30 requests per minute.
- Some endpoints also accept `-OrganizationId all` (noted in their help).
- `-ReadOnly` profiles refuse every request that is not a GET. Use one while evaluating a production tenant. This is a guard in the module, not a permission: also limit the role of the API credential.

## Examples

```powershell
Get-A1Organization
Get-A1Endpoint -All
Get-A1Endpoint -AllOrganizations -All | Select-Object OrganizationName, name, OS
Get-A1MissingUpdate -EndpointId $id
Remove-A1Endpoint -EndpointId $id -WhatIf
Invoke-A1Api -Path /organizations
```

Lists return one page unless `-All` is given. Changes support `-WhatIf` and `-Confirm`; destructive ones prompt by default. Requests with complex payloads take `-Body`; see the [API documentation](https://app.action1.com/apidocs/) for shapes.

## Backup, cleanup and helpers

`Export-A1*` / `Import-A1*` save and restore organizations, users and endpoint groups. `Remove-A1DuplicateEndpoint` and `Remove-A1DisconnectedEndpoint` tidy up (preview with `-WhatIf`). `Export-A1VulnerabilityEndpoint` writes a CSV. `Set-A1Debug` logs requests without headers or bodies.

## Tests

`pwsh -File tests/Test-Offline.ps1` needs no tenant or network.

`tests/Enter-TestCredential.cmd` prompts for a credential, then `tests/Test-Live.ps1` checks the real API (read-only unless given `-TestOrganizationId`).

## Commands

| Command | API |
|---|---|
| `Get-A1Organization` | `GET /organizations` |
| `New-A1Organization` | `POST /organizations` |
| `Set-A1Organization` | `PATCH /organizations/{orgId}` |
| `Remove-A1Organization` | `DELETE /organizations/{orgId}` |
| `Get-A1Me` | `GET /me` |
| `Set-A1Me` | `PATCH /me` |
| `Search-A1` | `GET /search/{orgId}` |
| `Get-A1EndpointStatus` | `GET /endpoints/status/{orgId}` |
| `Get-A1AgentInstaller` | `GET /endpoints/agent-installation/{orgId}/{installType}` |
| `Get-A1Endpoint` | `GET /endpoints/managed/{orgId}`<br>`GET /endpoints/managed/{orgId}/{endpointId}` |
| `Set-A1Endpoint` | `PATCH /endpoints/managed/{orgId}/{endpointId}` |
| `Remove-A1Endpoint` | `DELETE /endpoints/managed/{orgId}/{endpointId}` |
| `Move-A1Endpoint` | `POST /endpoints/managed/{orgId}/{endpointId}/move` |
| `Get-A1MissingUpdate` | `GET /endpoints/managed/{orgId}/{endpointId}/missing-updates` |
| `Get-A1EndpointGroup` | `GET /endpoints/groups/{orgId}`<br>`GET /endpoints/groups/{orgId}/{groupId}` |
| `New-A1EndpointGroup` | `POST /endpoints/groups/{orgId}` |
| `Set-A1EndpointGroup` | `PATCH /endpoints/groups/{orgId}/{groupId}` |
| `Remove-A1EndpointGroup` | `DELETE /endpoints/groups/{orgId}/{groupId}` |
| `Get-A1EndpointGroupMember` | `GET /endpoints/groups/{orgId}/{groupId}/contents` |
| `Update-A1EndpointGroupMember` | `POST /endpoints/groups/{orgId}/{groupId}/contents` |
| `New-A1RemoteSession` | `POST /endpoints/managed/{orgId}/{endpointId}/remote-sessions` |
| `Get-A1RemoteSession` | `GET /endpoints/managed/{orgId}/{endpointId}/remote-sessions/{sessionId}` |
| `Set-A1RemoteSession` | `PATCH /endpoints/managed/{orgId}/{endpointId}/remote-sessions/{sessionId}` |
| `Get-A1AgentDeployment` | `GET /endpoints/agent-deployment/{orgId}` |
| `Set-A1AgentDeployment` | `PATCH /endpoints/agent-deployment/{orgId}` |
| `Get-A1Deployer` | `GET /endpoints/deployers/{orgId}`<br>`GET /endpoints/deployers/{orgId}/{deployerId}` |
| `Remove-A1Deployer` | `DELETE /endpoints/deployers/{orgId}/{deployerId}` |
| `Get-A1DeployerInstaller` | `GET /endpoints/deployer-installation/{orgId}/windowsEXE` |
| `Get-A1DataSource` | `GET /data-sources/all`<br>`GET /data-sources/all/{dataSourceId}` |
| `New-A1DataSource` | `POST /data-sources/all` |
| `Set-A1DataSource` | `PATCH /data-sources/all/{dataSourceId}` |
| `Remove-A1DataSource` | `DELETE /data-sources/all/{dataSourceId}` |
| `Get-A1Script` | `GET /scripts/all`<br>`GET /scripts/all/{scriptId}` |
| `New-A1Script` | `POST /scripts/all` |
| `Set-A1Script` | `PATCH /scripts/all/{scriptId}` |
| `Remove-A1Script` | `DELETE /scripts/all/{scriptId}` |
| `Get-A1SettingTemplate` | `GET /setting-templates/all`<br>`GET /setting-templates/all/{templateId}` |
| `Get-A1Setting` | `GET /settings/all`<br>`GET /settings/all/{settingId}` |
| `New-A1Setting` | `POST /settings/all` |
| `Set-A1Setting` | `PATCH /settings/all/{settingId}` |
| `Remove-A1Setting` | `DELETE /settings/all/{settingId}` |
| `Get-A1Report` | `GET /reports/all`<br>`GET /reports/all/{reportOrCategoryId}` |
| `New-A1CustomReport` | `POST /reports/all/custom` |
| `Set-A1CustomReport` | `PATCH /reports/all/custom/{reportId}` |
| `Remove-A1CustomReport` | `DELETE /reports/all/custom/{reportId}` |
| `Get-A1ReportData` | `GET /reportdata/{orgId}/{reportId}/data` |
| `Get-A1ReportError` | `GET /reportdata/{orgId}/{reportId}/errors` |
| `Export-A1ReportData` | `GET /reportdata/{orgId}/{reportId}/export` |
| `Update-A1ReportData` | `POST /reportdata/{orgId}/{reportId}/requery` |
| `Get-A1ReportDrilldown` | `GET /reportdata/{orgId}/{reportId}/data/{reportRowId}/drilldown` |
| `Export-A1ReportDrilldown` | `GET /reportdata/{orgId}/{reportId}/data/{reportRowId}/export` |
| `Get-A1Package` | `GET /software-repository/{orgId}`<br>`GET /software-repository/{orgId}/{packageId}` |
| `New-A1Package` | `POST /software-repository/{orgId}` |
| `Set-A1Package` | `PATCH /software-repository/{orgId}/{packageId}` |
| `Remove-A1Package` | `DELETE /software-repository/{orgId}/{packageId}` |
| `Copy-A1Package` | `POST /software-repository/{orgId}/{packageId}/clone` |
| `New-A1PackageVersion` | `POST /software-repository/{orgId}/{packageId}/versions` |
| `Get-A1PackageVersion` | `GET /software-repository/{orgId}/{packageId}/versions/{versionId}` |
| `Set-A1PackageVersion` | `PATCH /software-repository/{orgId}/{packageId}/versions/{versionId}` |
| `Remove-A1PackageVersion` | `DELETE /software-repository/{orgId}/{packageId}/versions/{versionId}` |
| `Remove-A1PackageAdditionalAction` | `DELETE /software-repository/{orgId}/{packageId}/versions/{versionId}/additional-actions/{actionId}` |
| `Get-A1PackageMatchConflict` | `GET /software-repository/{orgId}/match-conflicts`<br>`GET /software-repository/{orgId}/{packageId}/match-conflicts` |
| `Start-A1PackageUpload` | `POST /software-repository/{orgId}/{packageId}/versions/{versionId}/upload` |
| `Send-A1PackageUploadChunk` | `PUT /software-repository/{orgId}/{packageId}/versions/{versionId}/upload` |
| `Get-A1Update` | `GET /updates/{orgId}`<br>`GET /updates/{orgId}/{packageId}` |
| `Get-A1UpdateEndpoint` | `GET /updates/{orgId}/{packageId}/versions/{versionId}/endpoints` |
| `Set-A1UpdateApproval` | `POST /updates/{orgId}/approvals` |
| `Get-A1InstalledSoftware` | `GET /installed-software/{orgId}/data` |
| `Update-A1InstalledSoftware` | `POST /installed-software/{orgId}/requery` |
| `Get-A1InstalledSoftwareError` | `GET /installed-software/{orgId}/errors` |
| `Get-A1EndpointSoftware` | `GET /installed-software/{orgId}/data/{endpointId}` |
| `Update-A1EndpointSoftware` | `POST /installed-software/{orgId}/requery/{endpointId}` |
| `Get-A1ActionTemplate` | `GET /automations/action-templates`<br>`GET /automations/action-templates/{templateId}` |
| `Get-A1AutomationSchedule` | `GET /automations/schedules/{orgId}`<br>`GET /automations/schedules/{orgId}/{automationId}` |
| `New-A1AutomationSchedule` | `POST /automations/schedules/{orgId}` |
| `Set-A1AutomationSchedule` | `PATCH /automations/schedules/{orgId}/{automationId}` |
| `Remove-A1AutomationSchedule` | `DELETE /automations/schedules/{orgId}/{automationId}` |
| `Get-A1AutomationDeploymentStatus` | `GET /automations/schedules/{orgId}/{automationId}/deployment-statuses` |
| `Remove-A1AutomationAction` | `DELETE /automations/schedules/{orgId}/{automationId}/actions/{actionId}` |
| `Get-A1AutomationInstance` | `GET /automations/instances/{orgId}`<br>`GET /automations/instances/{orgId}/{automationId}` |
| `Start-A1Automation` | `POST /automations/instances/{orgId}` |
| `Get-A1AutomationResult` | `GET /automations/instances/{orgId}/{instanceId}/endpoint-results` |
| `Get-A1AutomationResultDetail` | `GET /automations/instances/{orgId}/{instanceId}/endpoint-results/{endpointId}/details` |
| `Stop-A1Automation` | `POST /automations/instances/{orgId}/{instanceId}/stop` |
| `Get-A1Log` | `GET /logs/{orgId}` |
| `Get-A1Subscription` | `GET /subscription/enterprise` |
| `Start-A1SubscriptionTrial` | `POST /subscription/enterprise/trial` |
| `Request-A1SubscriptionQuote` | `POST /subscription/enterprise/quote` |
| `Get-A1EnterpriseUsage` | `GET /subscription/usage/enterprise` |
| `Get-A1OrganizationUsage` | `GET /subscription/usage/organizations`<br>`GET /subscription/usage/organizations/{orgId}` |
| `Get-A1Role` | `GET /roles`<br>`GET /roles/{roleId}` |
| `New-A1Role` | `POST /roles` |
| `Set-A1Role` | `PATCH /roles/{roleId}` |
| `Remove-A1Role` | `DELETE /roles/{roleId}` |
| `Copy-A1Role` | `POST /roles/{roleId}/clone` |
| `Get-A1RoleUser` | `GET /roles/{roleId}/users` |
| `Add-A1RoleUser` | `POST /roles/{roleId}/users/{userId}` |
| `Remove-A1RoleUser` | `DELETE /roles/{roleId}/users/{userId}` |
| `Get-A1Permission` | `GET /permissions` |
| `Get-A1Enterprise` | `GET /enterprise` |
| `Set-A1Enterprise` | `PATCH /enterprise` |
| `Request-A1EnterpriseClosure` | `POST /enterprise/request-closure` |
| `Undo-A1EnterpriseClosure` | `POST /enterprise/revoke-closure` |
| `Get-A1ReportSubscription` | `GET /me/report-subscriptions` |
| `New-A1ReportSubscription` | `POST /me/report-subscriptions` |
| `Set-A1ReportSubscription` | `PATCH /me/report-subscriptions/{subscriptionId}` |
| `Remove-A1ReportSubscription` | `DELETE /me/report-subscriptions/{subscriptionId}` |
| `Get-A1User` | `GET /users`<br>`GET /users/{userId}` |
| `New-A1User` | `POST /users` |
| `Set-A1User` | `PATCH /users/{userId}` |
| `Remove-A1User` | `DELETE /users/{userId}` |
| `Get-A1UserRole` | `GET /users/{userId}/roles` |
| `Get-A1Vulnerability` | `GET /vulnerabilities/{orgId}`<br>`GET /vulnerabilities/{orgId}/{cveId}` |
| `Get-A1VulnerabilityEndpoint` | `GET /vulnerabilities/{orgId}/{cveId}/endpoints` |
| `Get-A1CveDescription` | `GET /CVE-descriptions/{cveId}` |
| `Get-A1Remediation` | `GET /vulnerabilities/{orgId}/{cveId}/remediations` |
| `New-A1Remediation` | `POST /vulnerabilities/{orgId}/{cveId}/remediations` |
| `Set-A1Remediation` | `PATCH /vulnerabilities/{orgId}/{cveId}/remediations/{remediationId}` |
| `Remove-A1Remediation` | `DELETE /vulnerabilities/{orgId}/{cveId}/remediations/{remediationId}` |
| `Get-A1AuditEvent` | `GET /audit/events`<br>`GET /audit/events/{id}` |
| `Export-A1AuditEvent` | `GET /audit/export` |
