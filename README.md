# IT Automation Toolkit

PowerShell utilities for local Windows infrastructure diagnostics.

## Scripts

| Script | Purpose |
| --- | --- |
| Get-SystemHealth.ps1 | OS, CPU, memory and uptime |
| Get-DiskHealth.ps1 | Local disk capacity and free-space warnings |
| Get-ServiceHealth.ps1 | Selected Windows service status |

## Usage

Windows 10/11 with Windows PowerShell 5.1 or later. Run from the repository root:

```powershell
.\scripts\Get-SystemHealth.ps1
.\scripts\Get-DiskHealth.ps1 -WarningPercent 20
.\scripts\Get-ServiceHealth.ps1 -Name EventLog,Winmgmt
```

Scripts query local information only and do not change system settings or send data over the network. Results may contain machine-specific information; review before sharing. Service status is informational, not a determination that a service should be running.

## Status

Initial prototype. Windows runtime testing is pending. No production deployment is claimed.
