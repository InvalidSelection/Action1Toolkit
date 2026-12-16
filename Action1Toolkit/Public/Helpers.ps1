function Invoke-A1Api {
<#
.SYNOPSIS
Call any Action1 API path directly, for anything the wrapper functions do not cover yet.
.EXAMPLE
Invoke-A1Api -Path /organizations
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param(
        [ValidateSet('GET', 'POST', 'PUT', 'PATCH', 'DELETE')][string]$Method = 'GET',
        [Parameter(Mandatory)][ValidatePattern('^/')][string]$Path,
        [hashtable]$Query, $Body, [string]$OutFile, [string]$ProfileName
    )
    $arguments = @{ Method = $Method; Path = $Path; PathValues = @{}; QueryValues = @{}; ExtraQuery = $Query; ProfileName = $ProfileName; Body = $Body; OutFile = $OutFile }
    if ($Method -ne 'GET') { $arguments.Cmdlet = $PSCmdlet }
    Invoke-A1Operation @arguments
}

function Publish-A1PackageFile {
<#
.SYNOPSIS
Upload an installer to a software repository package version, in resumable chunks.
.EXAMPLE
Publish-A1PackageFile -OrganizationId all -PackageId $p -VersionId $v -Platform Windows_64 -Path .\setup.msi
#>
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [string]$OrganizationId,
        [Parameter(Mandatory)][string]$PackageId,
        [Parameter(Mandatory)][string]$VersionId,
        [Parameter(Mandatory)][ValidateSet('Windows_32', 'Windows_64', 'Windows_ARM64', 'Mac_IntelCPU', 'Mac_AppleSilicon')][string]$Platform,
        [Parameter(Mandatory)][string]$Path,
        [ValidateRange(5MB, 100MB)][int]$ChunkSize = 8MB,
        [string]$ProfileName
    )
    $file = Get-Item -LiteralPath $Path
    if (-not $PSCmdlet.ShouldProcess("$PackageId / $VersionId", "Upload $($file.Name)")) { return }
    $common = @{ PackageId = $PackageId; VersionId = $VersionId; Platform = $Platform; ProfileName = $ProfileName; Confirm = $false }
    if ($OrganizationId) { $common.OrganizationId = $OrganizationId }
    $init = Start-A1PackageUpload @common -ContentLength $file.Length
    $location = $init.Headers['X-Upload-Location']
    if (-not $location) { $location = $init.Headers['Location'] }
    if ($location -notmatch 'upload_id=([^&]+)') { throw 'Action1 did not return an upload ID.' }
    $uploadId = [uri]::UnescapeDataString($Matches[1])
    $stream = [IO.File]::OpenRead($file.FullName)
    try {
        $buffer = New-Object byte[] $ChunkSize
        $offset = [long]0
        while ($offset -lt $file.Length) {
            # Fill the whole chunk: the API needs equal sizes for all but the last.
            $read = 0
            while ($read -lt $ChunkSize) {
                $n = $stream.Read($buffer, $read, $ChunkSize - $read)
                if ($n -eq 0) { break }
                $read += $n
            }
            if ($read -eq 0) { throw 'The file ended early.' }
            $chunk = New-Object byte[] $read
            [Array]::Copy($buffer, $chunk, $read)
            $range = 'bytes {0}-{1}/{2}' -f $offset, ($offset + $read - 1), $file.Length
            $null = Send-A1PackageUploadChunk @common -UploadId $uploadId -Bytes $chunk -ContentRange $range
            $offset += $read
            Write-Progress -Activity "Uploading $($file.Name)" -PercentComplete (100 * $offset / $file.Length)
        }
    }
    finally { $stream.Dispose() }
    [pscustomobject]@{ PackageId = $PackageId; VersionId = $VersionId; Platform = $Platform; Bytes = $file.Length }
}
