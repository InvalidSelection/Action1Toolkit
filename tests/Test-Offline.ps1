# Runs without a tenant or network: the HTTP layer is replaced with a fake.
$ErrorActionPreference = 'Stop'
$env:ACTION1TOOLKIT_HOME = Join-Path ([IO.Path]::GetTempPath()) "a1test-$([guid]::NewGuid())"
$null = New-Item -ItemType Directory $env:ACTION1TOOLKIT_HOME
Import-Module (Join-Path $PSScriptRoot '../Action1Toolkit/Action1Toolkit.psd1') -Force
$module = Get-Module Action1Toolkit
foreach ($p in @{ Name = 'test'; ReadOnly = $false }, @{ Name = 'ro'; ReadOnly = $true }) {
    [pscustomobject]@{ Name = $p.Name; BaseUrl = 'https://app.action1.com/api/3.0'; ClientId = 'fake'
        Secret = (ConvertTo-SecureString 'fake' -AsPlainText -Force); SecretName = $null
        DefaultOrganizationId = 'org1'; ReadOnly = $p.ReadOnly } | Export-Clixml "$env:ACTION1TOOLKIT_HOME/$($p.Name).profile.xml"
}
& $module {
    $script:Log = New-Object System.Collections.ArrayList
    $script:Queue = New-Object System.Collections.Queue
    function script:Send-A1Http {
        param($Method, $Uri, $Headers, $Content, $ContentType)
        if ($Uri -like '*/oauth2/token') { $status = 200; $json = '{"access_token":"t","expires_in":3600}'; $h = @{} }
        else {
            $text = if ($Content) { [Text.Encoding]::UTF8.GetString($Content) }
            $null = $script:Log.Add([pscustomobject]@{ Method = $Method; Uri = [uri]$Uri; Body = $text; Headers = $Headers })
            if ($script:Queue.Count) { $next = $script:Queue.Dequeue(); $status, $json, $h = $next[0], $next[1], $next[2] }
            else { $status = 200; $json = '{}'; $h = @{} }
        }
        $h['Content-Type'] = 'application/json'
        [pscustomobject]@{ StatusCode = $status; Headers = $h; Bytes = [Text.Encoding]::UTF8.GetBytes($json) }
    }
}
$script:failures = 0; $script:passes = 0
function Assert($Condition, $Message) { if ($Condition) { $script:passes++ } else { $script:failures++; Write-Host "FAIL: $Message" } }
function Log { & $module { $script:Log } }
function Reset { & $module { $script:Log.Clear(); $script:Queue.Clear() } }
function Queue($Status, $Json, $Headers = @{}) { & $module { param($a) $script:Queue.Enqueue($a) } @($Status, $Json, $Headers) }

# 1. Every operation in the API is reachable through its function.
foreach ($op in Import-Csv (Join-Path $PSScriptRoot 'operations.csv')) {
    $command = Get-Command $op.function
    $names = [regex]::Matches($op.path, '\{(\w+)\}') | ForEach-Object { $_.Groups[1].Value }
    $arguments = @{ ProfileName = 'test' }
    $expected = $op.path
    foreach ($n in $names) {
        $param = if ($n -eq 'orgId') { 'OrganizationId' } else { (($n -split '_') | ForEach-Object { $_.Substring(0,1).ToUpper() + $_.Substring(1) }) -join '' }
        $value = if ($n -eq 'orgId') { 'org1' } else { "v-$n" }
        $arguments[$param] = $value
        $expected = $expected.Replace("{$n}", $value)
    }
    if ($op.function -eq 'Search-A1') { $arguments.SearchText = 'x' }
    if ($op.function -eq 'Start-A1PackageUpload') { $arguments.Platform = 'Windows_64'; $arguments.ContentLength = 1 }
    if ($op.function -eq 'Send-A1PackageUploadChunk') { $arguments.Platform = 'Windows_64'; $arguments.UploadId = 'u'; $arguments.Bytes = [byte[]](1); $arguments.ContentRange = 'bytes 0-0/1' }
    if ($command.Parameters.ContainsKey('Confirm')) { $arguments.Confirm = $false }
    Reset
    try { $null = & $command @arguments 3>$null } catch { Assert $false "$($op.function) $($op.method) $($op.path): $_"; continue }
    $sent = @(Log)
    Assert ($sent.Count -eq 1 -and $sent[0].Method -eq $op.method -and $sent[0].Uri.AbsolutePath -eq "/api/3.0$expected") "$($op.function): expected $($op.method) $expected, sent $($sent | ForEach-Object { "$($_.Method) $($_.Uri.AbsolutePath)" })"
    # 2. A read-only profile never sends anything but GET.
    if ($op.method -ne 'GET') {
        Reset; $arguments.ProfileName = 'ro'; $blocked = $false
        try { $null = & $command @arguments } catch { $blocked = "$_" -like '*read-only*' }
        Assert ($blocked -and @(Log).Count -eq 0) "$($op.function) was not blocked on a read-only profile"
    }
}

# 3. Behaviour
Reset
Queue 200 '{"items":[{"id":"a"}],"next_page":"/API/x?limit=1&from=1"}'
Queue 200 '{"items":[{"id":"b"}],"next_page":""}'
$r = @(Get-A1Endpoint -ProfileName test -Limit 1 -All)
Assert ($r.Count -eq 2 -and $r[1].id -eq 'b' -and @(Log)[1].Uri.Query -like '*from=1*') 'paging'
Reset
Queue 200 '{"items":[{"id":"o1","name":"One"},{"id":"o2","name":"Two"}],"next_page":""}'
Queue 200 '{"items":[{"id":"e1"}],"next_page":""}'
Queue 200 '{"items":[{"id":"e2"}],"next_page":""}'
$r = @(Get-A1EndpointGroup -ProfileName test -AllOrganizations)
Assert ($r.Count -eq 2 -and $r[1].OrganizationId -eq 'o2' -and $r[1].OrganizationName -eq 'Two') 'all organizations'
Reset
Queue 429 '{"retry_after":1}'
Queue 200 '{"id":"me"}'
$r = Get-A1Me -ProfileName test 3>$null
Assert ($r.id -eq 'me' -and @(Log).Count -eq 2) 'rate-limit retry'
Reset
Queue 401 '{}'
Queue 200 '{"id":"me"}'
Assert ((Get-A1Me -ProfileName test).id -eq 'me') 'token refresh'
Reset
Queue 403 '{"developer_message":"nope"}'
$msg = ''; try { Get-A1Me -ProfileName test } catch { $msg = "$_" }
Assert ($msg -like '*403*nope*') 'error detail'
Reset
New-A1Organization -ProfileName test -Name 'Client A' -Body @{ description = 'd' } -Confirm:$false | Out-Null
$sentBody = @(Log)[0].Body | ConvertFrom-Json
Assert ($sentBody.name -eq 'Client A' -and $sentBody.description -eq 'd') 'body merge'
Reset
Set-A1UpdateApproval -ProfileName test -Body @(, @{ approval_status = 'Approved' }) -Confirm:$false | Out-Null
Assert (@(Log)[0].Body.TrimStart().StartsWith('[')) 'one-item array body stays an array'
Reset
Remove-A1Endpoint -ProfileName test -EndpointId x -WhatIf
Assert (@(Log).Count -eq 0) 'WhatIf sends nothing'
Reset
$file = Join-Path $env:ACTION1TOOLKIT_HOME 'pkg.bin'
[IO.File]::WriteAllBytes($file, (New-Object byte[] (11MB)))
Queue 308 '' @{ 'X-Upload-Location' = 'https://app.action1.com/u?upload_id=abc' }
Queue 308 ''
Queue 200 '{}'
$null = Publish-A1PackageFile -ProfileName test -OrganizationId all -PackageId p -VersionId v -Platform Windows_64 -Path $file -ChunkSize 6MB -Confirm:$false
$s = @(Log)
Assert ($s.Count -eq 3 -and $s[1].Headers['Content-Range'] -eq "bytes 0-$(6MB-1)/$(11MB)" -and $s[2].Headers['Content-Range'] -eq "bytes $(6MB)-$(11MB-1)/$(11MB)") 'chunked upload'

Reset
$null = Get-A1User -ProfileName test
Assert (@(Log)[0].Uri.Query -eq '') 'no paging values are sent unless asked for'
Reset
Queue 200 '{"items":[{"id":"r1"},{"id":"r2"}],"total_items":2}'
Assert (@(Get-A1Role -ProfileName test).Count -eq 2) 'a list without next_page is unwrapped'
Reset
Queue 200 '{"items":[{"id":"t1"},{"id":"t2"}]}'
Assert (@(Get-A1ActionTemplate -ProfileName test).Count -eq 2) 'a list with only items is unwrapped'

# Every switch the helpers pass to a generated command must exist on it.
foreach ($f in Get-ChildItem (Join-Path $PSScriptRoot '../Action1Toolkit/Public/Extras.ps1'), (Join-Path $PSScriptRoot 'Test-Live.ps1')) {
    $ast = [System.Management.Automation.Language.Parser]::ParseFile($f.FullName, [ref]$null, [ref]$null)
    foreach ($call in $ast.FindAll({ $args[0] -is [System.Management.Automation.Language.CommandAst] }, $true)) {
        $name = $call.GetCommandName()
        if ($name -notlike '*-A1*') { continue }
        $target = Get-Command $name -ErrorAction SilentlyContinue
        if (-not $target) { continue }
        foreach ($p in $call.CommandElements | Where-Object { $_ -is [System.Management.Automation.Language.CommandParameterAst] }) {
            Assert ($target.Parameters.ContainsKey($p.ParameterName)) "$($f.Name): $name has no -$($p.ParameterName)"
        }
    }
}

# 4. Extras
function Page($Json) { Queue 200 ('{"items":' + $Json + ',"next_page":""}') }
Reset
Page '[{"id":"new","serial":"S1","status":"Connected","last_seen":"2026-12-01_10-00-00","name":"a"},{"id":"old","serial":"S1","status":"Disconnected","last_seen":"2026-01-01_10-00-00","name":"a"},{"id":"x","serial":"","status":"Disconnected","last_seen":"2026-01-01_10-00-00","name":"b"},{"id":"y","serial":"","status":"Disconnected","last_seen":"2026-01-02_10-00-00","name":"c"}]'
Remove-A1DuplicateEndpoint -ProfileName test -Confirm:$false
$d = @(Log | Where-Object Method -eq 'DELETE')
Assert ($d.Count -eq 1 -and $d[0].Uri.AbsolutePath -like '*/old') 'duplicate cleanup deletes only the older record'
Reset
Page '[{"id":"recent","status":"Disconnected","last_seen":"2999-01-01_10-00-00","name":"r"},{"id":"stale","status":"Disconnected","last_seen":"2020-01-01_10-00-00","name":"s"},{"id":"up","status":"Connected","last_seen":"2020-01-01_10-00-00","name":"u"}]'
Remove-A1DisconnectedEndpoint -ProfileName test -Days 30 -Confirm:$false
$d = @(Log | Where-Object Method -eq 'DELETE')
Assert ($d.Count -eq 1 -and $d[0].Uri.AbsolutePath -like '*/stale') 'disconnected cleanup respects status and age'
Reset
$json = Join-Path $env:ACTION1TOOLKIT_HOME 'g.json'
Page '[{"id":"g1","name":"Servers","include_filter":[{"field_name":"OS","mode":"include"}]}]'
$null = Export-A1EndpointGroup -ProfileName test -Path $json
Reset; Page '[]'
Import-A1EndpointGroup -ProfileName test -Path $json -Confirm:$false | Out-Null
$post = @(Log | Where-Object Method -eq 'POST')
Assert ($post.Count -eq 1 -and $post[0].Body -match '"include_filter":\s*\[') 'group export and import'
Reset; Page '[]'
Import-A1EndpointGroup -ProfileName test -Path $json -WhatIf
Assert (@(Log | Where-Object Method -ne 'GET').Count -eq 0) 'import WhatIf sends no changes'
Reset
Add-A1EndpointGroupMember -ProfileName test -GroupId g -EndpointId e1 -Confirm:$false | Out-Null
Assert (@(Log)[0].Body -match '^\s*\[' -and @(Log)[0].Body -match '"endpoint_id":\s*"e1"') 'add group member body'
Reset
$csv = Join-Path $env:ACTION1TOOLKIT_HOME 'v.csv'
Page '[{"name":"=cmd","id":"1"}]'
$null = Export-A1VulnerabilityEndpoint -ProfileName test -CveId CVE-1 -Path $csv
Assert ((Get-Content $csv -Raw) -match "'=cmd") 'CSV formula values are neutralised'
Reset
Set-A1CustomAttribute -ProfileName test -EndpointId e -Name Dept -Value IT -Confirm:$false | Out-Null
Assert (@(Log)[0].Body -match 'custom:Dept') 'custom attribute'
$log = Join-Path $env:ACTION1TOOLKIT_HOME 'd.log'
Set-A1Debug -Path $log; $null = Get-A1Me -ProfileName test; Set-A1Debug -Off
Assert ((Get-Content $log -Raw) -match 'GET https://.*/me -> 200' -and (Get-Content $log -Raw) -notmatch 'Bearer') 'debug log'

Remove-Item -Recurse -Force $env:ACTION1TOOLKIT_HOME
Remove-Item Env:ACTION1TOOLKIT_HOME
"$script:passes passed, $script:failures failed"
if ($script:failures) { exit 1 }
