Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'
if ($PSVersionTable.PSVersion.Major -lt 6) {
    Add-Type -AssemblyName System.Net.Http
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
}
$script:Tokens = @{}
$script:OrgCache = @{}
$script:CurrentProfile = $null
$script:Http = $null
$script:DebugLog = $null
$script:Regions = @{
    NorthAmerica  = 'https://app.action1.com/api/3.0'
    NorthAmerica2 = 'https://app.na-2.action1.com/api/3.0'
    Europe        = 'https://app.eu.action1.com/api/3.0'
    UnitedKingdom = 'https://app.uk.action1.com/api/3.0'
    Australia     = 'https://app.au.action1.com/api/3.0'
}
foreach ($folder in 'Private', 'Public') {
    Get-ChildItem -Path (Join-Path $PSScriptRoot $folder) -Filter *.ps1 | ForEach-Object { . $_.FullName }
}
