import re,os,collections
ROOT=os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','Action1Toolkit')
# Name | METHOD | path | query | body properties | flags (a: orgId accepts 'all', h: high impact, o: file output)
T='''
Get-A1Organization|GET|/organizations|admin
New-A1Organization|POST|/organizations||name,description
Set-A1Organization|PATCH|/organizations/{orgId}||name,description
Remove-A1Organization|DELETE|/organizations/{orgId}|||h
Get-A1Me|GET|/me
Set-A1Me|PATCH|/me||timezone
Search-A1|GET|/search/{orgId}|query!,limit
Get-A1EndpointStatus|GET|/endpoints/status/{orgId}
Get-A1AgentInstaller|GET|/endpoints/agent-installation/{orgId}/{installType}|||o
Get-A1Endpoint|GET|/endpoints/managed/{orgId}|limit,from,sortby,filter,fields,status,online_status,update_status,vulnerability_status,reboot_required,os,reset_cache||a
Get-A1Endpoint|GET|/endpoints/managed/{orgId}/{endpointId}|||a
Set-A1Endpoint|PATCH|/endpoints/managed/{orgId}/{endpointId}||comment,name
Remove-A1Endpoint|DELETE|/endpoints/managed/{orgId}/{endpointId}|||h
Move-A1Endpoint|POST|/endpoints/managed/{orgId}/{endpointId}/move||target_organization_id|h
Get-A1MissingUpdate|GET|/endpoints/managed/{orgId}/{endpointId}/missing-updates|limit,from,sortby,filter,approval_status,security_severity||a
Get-A1EndpointGroup|GET|/endpoints/groups/{orgId}|filter,sortby,from,limit
Get-A1EndpointGroup|GET|/endpoints/groups/{orgId}/{groupId}
New-A1EndpointGroup|POST|/endpoints/groups/{orgId}||name,description,include_filter,exclude_filter,include_filter_logic,exclude_filter_logic,uptime_alerts
Set-A1EndpointGroup|PATCH|/endpoints/groups/{orgId}/{groupId}||name,description,include_filter,exclude_filter,include_filter_logic,exclude_filter_logic,uptime_alerts
Remove-A1EndpointGroup|DELETE|/endpoints/groups/{orgId}/{groupId}|||h
Get-A1EndpointGroupMember|GET|/endpoints/groups/{orgId}/{groupId}/contents|limit,from,sortby,filter,fields,status,online_status,update_status,vulnerability_status,reboot_required,os
Update-A1EndpointGroupMember|POST|/endpoints/groups/{orgId}/{groupId}/contents||*
New-A1RemoteSession|POST|/endpoints/managed/{orgId}/{endpointId}/remote-sessions||connection_type,current_ip|h
Get-A1RemoteSession|GET|/endpoints/managed/{orgId}/{endpointId}/remote-sessions/{sessionId}
Set-A1RemoteSession|PATCH|/endpoints/managed/{orgId}/{endpointId}/remote-sessions/{sessionId}||current_monitor
Get-A1AgentDeployment|GET|/endpoints/agent-deployment/{orgId}
Set-A1AgentDeployment|PATCH|/endpoints/agent-deployment/{orgId}||ad_domain,domain_name,exclude_DCs,exclude_workstations,exclude_servers,exclude_computer_list_enabled,exclude_computer_list,computer_list|h
Get-A1Deployer|GET|/endpoints/deployers/{orgId}|status,filter,sortby,from,limit,os,installed_since
Get-A1Deployer|GET|/endpoints/deployers/{orgId}/{deployerId}
Remove-A1Deployer|DELETE|/endpoints/deployers/{orgId}/{deployerId}|||h
Get-A1DeployerInstaller|GET|/endpoints/deployer-installation/{orgId}/windowsEXE|||o
Get-A1DataSource|GET|/data-sources/all|builtin
Get-A1DataSource|GET|/data-sources/all/{dataSourceId}
New-A1DataSource|POST|/data-sources/all||name,description,language,script_text,columns,status
Set-A1DataSource|PATCH|/data-sources/all/{dataSourceId}||name,description,language,script_text,columns,status
Remove-A1DataSource|DELETE|/data-sources/all/{dataSourceId}|||h
Get-A1Script|GET|/scripts/all|builtin,platform
Get-A1Script|GET|/scripts/all/{scriptId}
New-A1Script|POST|/scripts/all||name,description,language,script_text,reboot_exit_codes,params,platform
Set-A1Script|PATCH|/scripts/all/{scriptId}||name,description,language,script_text,reboot_exit_codes,params
Remove-A1Script|DELETE|/scripts/all/{scriptId}|||h
Get-A1SettingTemplate|GET|/setting-templates/all|filter
Get-A1SettingTemplate|GET|/setting-templates/all/{templateId}
Get-A1Setting|GET|/settings/all|filter,sortby,from,limit,category
Get-A1Setting|GET|/settings/all/{settingId}
New-A1Setting|POST|/settings/all||value,scope,template_id
Set-A1Setting|PATCH|/settings/all/{settingId}||value,scope
Remove-A1Setting|DELETE|/settings/all/{settingId}|||h
Get-A1Report|GET|/reports/all|subtree
Get-A1Report|GET|/reports/all/{reportOrCategoryId}
New-A1CustomReport|POST|/reports/all/custom||name,description,data_sources,filter_set,simple_columns,summary_columns,drilldown_columns,column_aliases
Set-A1CustomReport|PATCH|/reports/all/custom/{reportId}||name,description,data_sources,filter_set,simple_columns,summary_columns,drilldown_columns,column_aliases
Remove-A1CustomReport|DELETE|/reports/all/custom/{reportId}|||h
Get-A1ReportData|GET|/reportdata/{orgId}/{reportId}/data|from,limit,sortby,filter,live_only,details,endpoint_id
Get-A1ReportError|GET|/reportdata/{orgId}/{reportId}/errors|from,limit,sortby,filter
Export-A1ReportData|GET|/reportdata/{orgId}/{reportId}/export|format,from,limit,sortby,filter,live_only||o
Update-A1ReportData|POST|/reportdata/{orgId}/{reportId}/requery|endpoint_id
Get-A1ReportDrilldown|GET|/reportdata/{orgId}/{reportId}/data/{reportRowId}/drilldown|from,limit,sortby,filter,live_only
Export-A1ReportDrilldown|GET|/reportdata/{orgId}/{reportId}/data/{reportRowId}/export|format||o
Get-A1Package|GET|/software-repository/{orgId}|filter,builtin,custom,sortby,from,limit,match_name,match_version,fields,platform||a
Get-A1Package|GET|/software-repository/{orgId}/{packageId}|fields||a
New-A1Package|POST|/software-repository/{orgId}||name,vendor,description,internal_notes,platform|a
Set-A1Package|PATCH|/software-repository/{orgId}/{packageId}||name,vendor,description,internal_notes|a
Remove-A1Package|DELETE|/software-repository/{orgId}/{packageId}|||ah
Copy-A1Package|POST|/software-repository/{orgId}/{packageId}/clone|||a
New-A1PackageVersion|POST|/software-repository/{orgId}/{packageId}/versions||version,app_name_match,notes,release_date,update_type,security_severity,security_CVE,EULA_text,EULA_accepted,approval_status,scoped_approvals,silent_install_switches,success_exit_codes,minimum_required_agent_version,additional_actions,OS,uninstall_app_name_match,file_name,install_type,silent_uninstall_switches,reboot_exit_codes,allow_x86_x64_on_arm|a
Get-A1PackageVersion|GET|/software-repository/{orgId}/{packageId}/versions/{versionId}|||a
Set-A1PackageVersion|PATCH|/software-repository/{orgId}/{packageId}/versions/{versionId}||version,app_name_match,notes,release_date,update_type,security_severity,security_CVE,EULA_text,EULA_accepted,approval_status,scoped_approvals,silent_install_switches,success_exit_codes,minimum_required_agent_version,additional_actions,OS,uninstall_app_name_match,file_name,install_type,silent_uninstall_switches,reboot_exit_codes,allow_x86_x64_on_arm
Remove-A1PackageVersion|DELETE|/software-repository/{orgId}/{packageId}/versions/{versionId}|||h
Remove-A1PackageAdditionalAction|DELETE|/software-repository/{orgId}/{packageId}/versions/{versionId}/additional-actions/{actionId}|||ah
Get-A1PackageMatchConflict|GET|/software-repository/{orgId}/match-conflicts|app_name_match||a
Get-A1PackageMatchConflict|GET|/software-repository/{orgId}/{packageId}/match-conflicts|app_name_match||a
Start-A1PackageUpload|POST|/software-repository/{orgId}/{packageId}/versions/{versionId}/upload|platform!||a
Send-A1PackageUploadChunk|PUT|/software-repository/{orgId}/{packageId}/versions/{versionId}/upload|platform!,upload_id!
Get-A1Update|GET|/updates/{orgId}|filter,sortby,from,limit,approval_status,custom,builtin,security_severity,fields,only_latest,update_sla_start_day,update_sla_end_day||a
Get-A1Update|GET|/updates/{orgId}/{packageId}|filter,sortby,from,limit,approval_status,custom,builtin,security_severity,fields,only_latest||a
Get-A1UpdateEndpoint|GET|/updates/{orgId}/{packageId}/versions/{versionId}/endpoints|from,limit,sortby,filter||a
Set-A1UpdateApproval|POST|/updates/{orgId}/approvals||*|ah
Get-A1InstalledSoftware|GET|/installed-software/{orgId}/data|from,limit,sortby,filter,live_only
Update-A1InstalledSoftware|POST|/installed-software/{orgId}/requery
Get-A1InstalledSoftwareError|GET|/installed-software/{orgId}/errors|from,limit,sortby,filter
Get-A1EndpointSoftware|GET|/installed-software/{orgId}/data/{endpointId}|from,limit,sortby,filter
Update-A1EndpointSoftware|POST|/installed-software/{orgId}/requery/{endpointId}
Get-A1ActionTemplate|GET|/automations/action-templates|applicable_to
Get-A1ActionTemplate|GET|/automations/action-templates/{templateId}
Get-A1AutomationSchedule|GET|/automations/schedules/{orgId}|from,limit,sortby,filter
Get-A1AutomationSchedule|GET|/automations/schedules/{orgId}/{automationId}
New-A1AutomationSchedule|POST|/automations/schedules/{orgId}||name,retry_minutes,actions,endpoints,settings,settings_timezone|h
Set-A1AutomationSchedule|PATCH|/automations/schedules/{orgId}/{automationId}||name,retry_minutes,actions,endpoints,settings,settings_timezone|h
Remove-A1AutomationSchedule|DELETE|/automations/schedules/{orgId}/{automationId}|||h
Get-A1AutomationDeploymentStatus|GET|/automations/schedules/{orgId}/{automationId}/deployment-statuses
Remove-A1AutomationAction|DELETE|/automations/schedules/{orgId}/{automationId}/actions/{actionId}|||h
Get-A1AutomationInstance|GET|/automations/instances/{orgId}|from,limit,sortby,filter,status,completed,endpoint_id
Get-A1AutomationInstance|GET|/automations/instances/{orgId}/{automationId}
Start-A1Automation|POST|/automations/instances/{orgId}||name,retry_minutes,actions,endpoints|h
Get-A1AutomationResult|GET|/automations/instances/{orgId}/{instanceId}/endpoint-results|from,limit,sortby,filter,last_status
Get-A1AutomationResultDetail|GET|/automations/instances/{orgId}/{instanceId}/endpoint-results/{endpointId}/details
Stop-A1Automation|POST|/automations/instances/{orgId}/{instanceId}/stop|||h
Get-A1Log|GET|/logs/{orgId}|from,limit,sortby,level
Get-A1Subscription|GET|/subscription/enterprise
Start-A1SubscriptionTrial|POST|/subscription/enterprise/trial||endpoint_count,comments|h
Request-A1SubscriptionQuote|POST|/subscription/enterprise/quote||endpoint_count,comments|h
Get-A1EnterpriseUsage|GET|/subscription/usage/enterprise
Get-A1OrganizationUsage|GET|/subscription/usage/organizations
Get-A1OrganizationUsage|GET|/subscription/usage/organizations/{orgId}
Get-A1Role|GET|/roles|from,limit,sortby,filter,fields
Get-A1Role|GET|/roles/{roleId}
New-A1Role|POST|/roles||name,description,scoped_permissions|h
Set-A1Role|PATCH|/roles/{roleId}||name,description,scoped_permissions|h
Remove-A1Role|DELETE|/roles/{roleId}|||h
Copy-A1Role|POST|/roles/{roleId}/clone
Get-A1RoleUser|GET|/roles/{roleId}/users|from,limit,sortby,filter
Add-A1RoleUser|POST|/roles/{roleId}/users/{userId}|||h
Remove-A1RoleUser|DELETE|/roles/{roleId}/users/{userId}|||h
Get-A1Permission|GET|/permissions|from,limit,sortby,filter
Get-A1Enterprise|GET|/enterprise
Set-A1Enterprise|PATCH|/enterprise||name,description|h
Request-A1EnterpriseClosure|POST|/enterprise/request-closure||reason|h
Undo-A1EnterpriseClosure|POST|/enterprise/revoke-closure||reason|h
Get-A1ReportSubscription|GET|/me/report-subscriptions|from,limit
New-A1ReportSubscription|POST|/me/report-subscriptions||name,report_id,schedule
Set-A1ReportSubscription|PATCH|/me/report-subscriptions/{subscriptionId}||name,report_id,schedule
Remove-A1ReportSubscription|DELETE|/me/report-subscriptions/{subscriptionId}|||h
Get-A1User|GET|/users|from,limit,filter,user_type
Get-A1User|GET|/users/{userId}
New-A1User|POST|/users||email,first_name,last_name,phone,user_type,timezone,enabled,session_timeout|h
Set-A1User|PATCH|/users/{userId}||email,first_name,last_name,phone,timezone,enabled,session_timeout|h
Remove-A1User|DELETE|/users/{userId}|||h
Get-A1UserRole|GET|/users/{userId}/roles|from,limit
Get-A1Vulnerability|GET|/vulnerabilities/{orgId}|published_date_start,published_date_end,remediation_required_start_day,remediation_required_end_day,score,remediation_status,endpoint_id,CVEIDs,from,limit,sortby,filter,reset_cache||a
Get-A1Vulnerability|GET|/vulnerabilities/{orgId}/{cveId}
Get-A1VulnerabilityEndpoint|GET|/vulnerabilities/{orgId}/{cveId}/endpoints|product_names,from,limit,sortby,filter||a
Get-A1CveDescription|GET|/CVE-descriptions/{cveId}
Get-A1Remediation|GET|/vulnerabilities/{orgId}/{cveId}/remediations|filter,sortby,from,limit
New-A1Remediation|POST|/vulnerabilities/{orgId}/{cveId}/remediations||comment,product_name
Set-A1Remediation|PATCH|/vulnerabilities/{orgId}/{cveId}/remediations/{remediationId}||comment
Remove-A1Remediation|DELETE|/vulnerabilities/{orgId}/{cveId}/remediations/{remediationId}|||h
Get-A1AuditEvent|GET|/audit/events|event,timefrom,timeto,from,limit,sortby,filter,from_id
Export-A1AuditEvent|GET|/audit/export|event,timefrom,timeto,from,limit,sortby,filter,from_id,format||o
Get-A1AuditEvent|GET|/audit/events/{id}
'''
rows=[]
for l in T.strip().split('\n'):
    p=(l.split('|')+['']*6)[:6]
    rows.append(dict(name=p[0],m=p[1],path=p[2],q=[x for x in p[3].split(',') if x],b=[x for x in p[4].split(',') if x],f=p[5]))
def pascal(s):
    if s=='orgId': return 'OrganizationId'
    if s=='query': return 'SearchText'
    return ''.join(w[:1].upper()+w[1:] for w in s.split('_'))
groups=collections.OrderedDict()
for r in rows: groups.setdefault(r['name'],[]).append(r)
CAT=[('Organizations',('organizations','enterprise','me','subscription')),('Endpoints',('endpoints',)),('Automation',('automations','scripts','data-sources','settings','setting-templates')),('Reports',('reports','reportdata','logs','audit','search')),('Software',('software-repository','updates','installed-software')),('Security',('users','roles','permissions','vulnerabilities','CVE-descriptions'))]
files=collections.defaultdict(list)
for name,ops in groups.items():
    ops=sorted(ops,key=lambda r:r['path'].count('{'))
    base=ops[0]; item=ops[1] if len(ops)>1 else None
    if name=='Get-A1AuditEvent': pass
    verb=name.split('-')[0]
    pid=lambda r:[x for x in re.findall(r'{(\w+)}',r['path'])]
    allp=[]
    for r in ops:
        for x in pid(r):
            if x not in allp: allp.append(x)
    itemids=[x for x in pid(item) if x not in pid(base)] if item else []
    mut=base['m']!='GET'; high='h' in base['f']
    params=[]
    def add(decl):
        params.append(decl)
    for x in allp:
        P=pascal(x); a=[]
        if x=='orgId':
            add("[Parameter(ValueFromPipelineByPropertyName)][string]$OrganizationId")
            continue
        attrs=[]
        if x in itemids:
            attrs.append("[Parameter(Mandatory, ParameterSetName='Item', Position=0, ValueFromPipelineByPropertyName)]")
        else:
            last=pid(base)[-1]==x and not item
            attrs.append("[Parameter(Mandatory, ValueFromPipelineByPropertyName%s)]"%(', Position=0' if last else ''))
            if last: attrs.append("[Alias('id')]")
        if x=='installType':
            add(''.join(attrs)+"[string]$InstallType")
        else: add(''.join(attrs)+"[string]$"+P)
    qs=[]
    for r in ops:
        for q in r['q']:
            req=q.endswith('!'); q=q.rstrip('!')
            if q in [a for a,_ in qs]: continue
            P=pascal(q)
            if q=='endpoint_id': P='EndpointId'
            if P in [pascal(x) for x in allp]: continue
            qs.append((q,P))
            t='Nullable[int]' if q in ('from','limit') else 'object'
            st="[Parameter(Mandatory)]" if req else ''
            if item and r is base: st="[Parameter(%sParameterSetName='List')]"%('Mandatory, ' if req else '')
            if item and r is base and any(q==z.rstrip('!') for z in item['q']): st=''
            add(st+"[%s]$%s"%(t,P))
    paged='from' in base['q'] or 'limit' in base['q'] and 'from' in base['q']
    if paged: add(("[Parameter(ParameterSetName='List')]" if item else '')+"[switch]$All")
    orgLoop = not mut and 'orgId' in base['path']
    if orgLoop: add("[switch]$AllOrganizations")
    body=base['b']; star=body==['*']
    bprops=[] if star else body
    seen=[pascal(x) for x in allp]+[P for _,P in qs]
    bmap=[]
    for b in bprops:
        P=pascal(b)
        if P in seen: P='New'+P
        bmap.append((b,P)); add("[object]$%s"%P)
    hasBody = mut and (body or False)
    if hasBody: add("[object]$Body")
    if 'o' in base['f']: add("[string]$OutFile")
    if not mut: add("[hashtable]$Query")
    else: add("[hashtable]$Query")
    add("[string]$ProfileName")
    if name=='Start-A1PackageUpload': add("[Parameter(Mandatory)][long]$ContentLength")
    if name=='Send-A1PackageUploadChunk':
        add("[Parameter(Mandatory)][byte[]]$Bytes"); add("[Parameter(Mandatory)][string]$ContentRange")
    cmd=[]
    if mut:
        cmd.append("SupportsShouldProcess")
        cmd.append("ConfirmImpact='%s'"%('High' if high else 'Medium'))
    if item: cmd.append("DefaultParameterSetName='List'")
    syn='; '.join('%s %s'%(r['m'],r['path']) for r in ops)
    out=[]
    out.append("function %s {"%name)
    out.append("<#\n.SYNOPSIS\nAction1 API: %s\n%s%s#>"%(syn,
        (".DESCRIPTION\nBody properties can be passed as parameters or through -Body.\n" if bmap else ".DESCRIPTION\nPass the request payload with -Body (hashtable, object or array).\n" if star else ''),
        ".NOTES\nOrganization scope accepts 'all'.\n" if 'a' in base['f'] else ''))
    out.append("    [CmdletBinding(%s)]"%', '.join(cmd))
    out.append("    param(\n        %s\n    )"%',\n        '.join(params))
    out.append("    process {")
    out.append("        $path = '%s'"%base['path'])
    if item:
        out.append("        if ($PSCmdlet.ParameterSetName -eq 'Item') { $path = '%s' }"%item['path'])
    ids='; '.join("%s = $%s"%(x,pascal(x)) for x in allp if x!='orgId')
    q='; '.join("'%s' = $%s"%(a,P) for a,P in qs)
    a=["-Method %s"%base['m'],"-Path $path","-PathValues @{ %s }"%ids if ids else "-PathValues @{}",
       "-QueryValues @{ %s }"%q if q else "-QueryValues @{}","-ExtraQuery $Query","-ProfileName $ProfileName"]
    if 'orgId' in allp: a.append("-OrganizationId $OrganizationId")
    if orgLoop: a.append("-AllOrganizations:$AllOrganizations")
    if paged: a.append("-All:$All")
    if hasBody:
        if bmap:
            out.append("        $fields = @{}")
            for b,P in bmap:
                out.append("        if ($PSBoundParameters.ContainsKey('%s')) { $fields['%s'] = $%s }"%(P,b,P))
            out.append("        $payload = Merge-A1Body -Body $Body -Fields $fields")
        else: out.append("        $payload = $Body")
        a.append("-Body $payload")
    if 'o' in base['f']: a.append("-OutFile $OutFile")
    if name=='Start-A1PackageUpload':
        a.append("-Headers @{ 'X-Upload-Content-Type' = 'application/octet-stream'; 'X-Upload-Content-Length' = $ContentLength }")
        a.append("-ReturnResponse")
    if name=='Send-A1PackageUploadChunk':
        a.append("-ContentBytes $Bytes -Headers @{ 'Content-Range' = $ContentRange } -ReturnResponse")
    if mut: a.append("-Cmdlet $PSCmdlet")
    if name=='Get-A1OrganizationUsage':
        out.append("        if ($OrganizationId) { $path = '%s' }"%item['path'])
    out.append("        Invoke-A1Operation "+' '.join(a))
    out.append("    }\n}\n")
    seg=base['path'].split('/')[1]
    cat=next(c for c,s in CAT if seg in s)
    files[cat].append('\n'.join(out))
for c,fs in files.items():
    open(f'{ROOT}/Public/{c}.ps1','w').write('# Generated from the Action1 OpenAPI specification.\n\n'+'\n'.join(fs))
open(f'{ROOT}/../tests/operations.csv','w').write('function,method,path\n'+''.join(f"{r['name']},{r['m']},{r['path']}\n" for r in rows))
print(len(rows),'operations',len(groups),'functions')
