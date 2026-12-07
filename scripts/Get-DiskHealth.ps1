#Requires -Version 5.1
[CmdletBinding()]
param([ValidateRange(1,99)][int]$WarningPercent = 15)
Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' -ErrorAction Stop | Where-Object { $_.Size -gt 0 } | ForEach-Object {
    $free = 100 * $_.FreeSpace / $_.Size
    [pscustomobject]@{ Drive = $_.DeviceID; TotalGB = [math]::Round($_.Size / 1GB,2); FreeGB = [math]::Round($_.FreeSpace / 1GB,2); FreePercent = [math]::Round($free,2); Status = if ($free -lt $WarningPercent) {'Warning'} else {'OK'} }
}
