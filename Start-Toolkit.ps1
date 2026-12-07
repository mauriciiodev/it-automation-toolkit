#Requires -Version 5.1
[CmdletBinding()]
param()
$modules = @{'1'='Get-SystemHealth.ps1';'2'='Get-DiskHealth.ps1';'3'='Get-ServiceHealth.ps1';'4'='Get-NetworkHealth.ps1';'5'='Get-SoftwareInventory.ps1';'6'='New-HealthReport.ps1'}
do {
    Write-Host '=== IT AUTOMATION TOOLKIT ===' -ForegroundColor Cyan
    Write-Host '1 System | 2 Disk | 3 Services | 4 Network | 5 Software | 6 HTML report | 0 Exit'
    $choice = Read-Host 'Select'
    if ($modules.ContainsKey($choice)) {
        try { & (Join-Path $PSScriptRoot ('scripts/' + $modules[$choice])) | Out-Host }
        catch { Write-Warning $_.Exception.Message }
    }
} while ($choice -ne '0')
