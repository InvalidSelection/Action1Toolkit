function Set-A1Profile {
<#
.SYNOPSIS
Create or replace a saved Action1 connection. Prompts for the client ID and secret.
.DESCRIPTION
The secret is typed at a hidden prompt. On Windows it is encrypted with DPAPI, readable only by
the same Windows user on the same computer. Elsewhere, pass -UseSecretVault to keep it in a
Microsoft.PowerShell.SecretManagement vault.
.EXAMPLE
Set-A1Profile -Name personal -Region NorthAmerica
.EXAMPLE
Set-A1Profile -Name work -Region NorthAmerica -ReadOnly
#>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][ValidatePattern('^[A-Za-z0-9_-]+$')][string]$Name,
        [ValidateSet('NorthAmerica', 'NorthAmerica2', 'Europe', 'UnitedKingdom', 'Australia')][string]$Region = 'NorthAmerica',
        [string]$BaseUrl,
        [string]$ClientId,
        [securestring]$ClientSecret,
        [string]$DefaultOrganizationId,
        [switch]$ReadOnly,
        [switch]$UseSecretVault,
        [switch]$MakeDefault
    )
    if ($BaseUrl) {
        $uri = [uri]$BaseUrl
        $official = $uri.Scheme -eq 'https' -and $uri.Host -like '*.action1.com'
        if (-not $official -and -not $uri.IsLoopback) { throw 'BaseUrl must be an https *.action1.com address (or loopback for testing).' }
    }
    else { $BaseUrl = $script:Regions[$Region] }
    if (-not $UseSecretVault -and -not (Test-A1Windows)) {
        throw 'This platform cannot encrypt the secret on disk. Use -UseSecretVault with Microsoft.PowerShell.SecretManagement.'
    }
    if (-not $ClientId) { $ClientId = Read-Host 'Action1 API Client ID' }
    if (-not $ClientSecret) { $ClientSecret = Read-Host 'Action1 API Client Secret' -AsSecureString }
    if (-not $ClientId -or $ClientSecret.Length -eq 0) { throw 'Both a client ID and a secret are required.' }
    $root = Get-A1ConfigRoot
    $null = New-Item -ItemType Directory -Path $root -Force
    $secretName = $null; $stored = $ClientSecret
    if ($UseSecretVault) {
        $secretName = "Action1Toolkit-$Name"
        Set-Secret -Name $secretName -SecureStringSecret $ClientSecret
        $stored = $null
    }
    [pscustomobject]@{
        Name = $Name; BaseUrl = $BaseUrl.TrimEnd('/'); ClientId = $ClientId.Trim(); Secret = $stored
        SecretName = $secretName; DefaultOrganizationId = $DefaultOrganizationId; ReadOnly = [bool]$ReadOnly
    } | Export-Clixml -Path (Join-Path $root "$Name.profile.xml")
    $script:Tokens.Remove($Name); $script:OrgCache.Remove($Name)
    if ($MakeDefault -or -not (Test-Path (Join-Path $root 'default.txt'))) { Set-Content (Join-Path $root 'default.txt') $Name }
    Get-A1Profile -Name $Name
}

function Get-A1Profile {
    <# .SYNOPSIS List saved connections (secrets are never shown). #>
    param([string]$Name = '*')
    $root = Get-A1ConfigRoot
    if (-not (Test-Path $root)) { return }
    Get-ChildItem -Path $root -Filter "$Name.profile.xml" | ForEach-Object {
        Import-Clixml $_.FullName | Select-Object Name, BaseUrl, ClientId, DefaultOrganizationId, ReadOnly
    }
}

function Use-A1Profile {
    <# .SYNOPSIS Choose the profile for this session, or with -MakeDefault for future sessions. #>
    param([Parameter(Mandatory)][string]$Name, [switch]$MakeDefault)
    $null = Read-A1ProfileFile $Name
    $script:CurrentProfile = $Name
    if ($MakeDefault) { Set-Content (Join-Path (Get-A1ConfigRoot) 'default.txt') $Name }
}

function Set-A1DefaultOrganization {
    <# .SYNOPSIS Save the organization used when -OrganizationId is omitted. #>
    param([Parameter(Mandatory)][AllowEmptyString()][string]$OrganizationId, [string]$ProfileName)
    $config = Read-A1ProfileFile $ProfileName
    $config.DefaultOrganizationId = $OrganizationId
    $config | Export-Clixml -Path (Join-Path (Get-A1ConfigRoot) "$($config.Name).profile.xml")
}

function Remove-A1Profile {
    <# .SYNOPSIS Delete a saved connection. #>
    [CmdletBinding(SupportsShouldProcess)]
    param([Parameter(Mandatory)][string]$Name)
    $config = Read-A1ProfileFile $Name
    if ($PSCmdlet.ShouldProcess($Name, 'Delete Action1 profile')) {
        if ($config.SecretName) { Remove-Secret -Name $config.SecretName -Vault (Get-SecretVault | Where-Object IsDefault).Name }
        Remove-Item (Join-Path (Get-A1ConfigRoot) "$Name.profile.xml")
        $default = Join-Path (Get-A1ConfigRoot) 'default.txt'
        if ((Test-Path $default) -and (Get-Content $default -Raw).Trim() -eq $Name) { Remove-Item $default }
        $script:Tokens.Remove($Name); $script:OrgCache.Remove($Name)
        if ($script:CurrentProfile -eq $Name) { $script:CurrentProfile = $null }
    }
}

function Test-A1Connection {
    <# .SYNOPSIS Sign in and count the organizations the credential can see. Changes nothing. #>
    param([string]$ProfileName)
    $config = Read-A1ProfileFile $ProfileName
    $null = Get-A1Token $config -Force
    $orgs = @(Get-A1OrganizationList $config)
    [pscustomobject]@{ Profile = $config.Name; BaseUrl = $config.BaseUrl; Authenticated = $true; Organizations = $orgs.Count; ReadOnly = $config.ReadOnly }
}
