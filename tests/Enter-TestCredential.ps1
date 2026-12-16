# Run this yourself, signed in as the Windows account the tests will run under.
# It prompts for an Action1 API client ID and secret; the secret is hidden and saved encrypted.
$ErrorActionPreference = 'Stop'
try {
    Import-Module (Join-Path $PSScriptRoot '../Action1Toolkit/Action1Toolkit.psd1') -Force
    $regions = 'NorthAmerica', 'NorthAmerica2', 'Europe', 'UnitedKingdom', 'Australia'
    $region = Read-Host "Region: $($regions -join ', ') [NorthAmerica]"
    if (-not $region) { $region = 'NorthAmerica' }
    Set-A1Profile -Name test -Region $region -MakeDefault | Format-List
    Test-A1Connection -ProfileName test | Format-List
    Write-Host 'Saved. Tell Claude it is done.' -ForegroundColor Green
}
catch { Write-Host $_ -ForegroundColor Red }
Read-Host 'Press Enter to close'
