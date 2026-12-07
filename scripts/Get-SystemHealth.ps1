#Requires -Version 5.1
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor
[pscustomobject]@{
    OS = $os.Caption
    CPU = ($cpu.Name -join '; ')
    MemoryTotalGB = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
    MemoryFreeGB = [math]::Round($os.FreePhysicalMemory / 1MB, 2)
    UptimeHours = [math]::Round(((Get-Date) - $os.LastBootUpTime).TotalHours, 2)
}
