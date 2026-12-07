# IT Automation Toolkit

[![Windows checks](https://github.com/mauriciiodev/it-automation-toolkit/actions/workflows/windows-checks.yml/badge.svg)](https://github.com/mauriciiodev/it-automation-toolkit/actions/workflows/windows-checks.yml)

PowerShell utilities for local Windows infrastructure diagnostics.

## Scripts

| Script | Purpose |
| --- | --- |
| Get-SystemHealth.ps1 | OS, CPU, memory and uptime |
| Get-DiskHealth.ps1 | Local disk capacity and free-space warnings |
| Get-ServiceHealth.ps1 | Selected Windows service status |

| Get-NetworkHealth.ps1 | Local IP, gateway and DNS configuration |
| Get-SoftwareInventory.ps1 | Registry-based desktop software inventory |
| New-HealthReport.ps1 | Local HTML report (system, disks and services) |

## Usage

Windows 10/11 with Windows PowerShell 5.1 or later. Run from the repository root:

```powershell
.\Start-Toolkit.ps1
.\scripts\Get-SystemHealth.ps1
.\scripts\Get-DiskHealth.ps1 -WarningPercent 20
.\scripts\Get-ServiceHealth.ps1 -Name EventLog,Winmgmt
```

Diagnostic scripts query local information only and do not change system settings or send data over the network. The report script writes a local HTML file. Network and software inventory can reveal sensitive environment details. Results may contain machine-specific information; review before sharing. Service status is informational, not a determination that a service should be running.

## Status

Version 0.3 preview. Version 0.2 passed hosted Windows syntax and smoke checks. Version 0.3 validation is pending. No production deployment is claimed.

## Português

Kit de diagnóstico local para Windows 10/11. Execute ` .\Start-Toolkit.ps1 ` no PowerShell para abrir o menu. O relatório HTML é salvo em `reports/`. Revise os resultados antes de compartilhar: podem conter informações do ambiente. O inventário consulta o registro e não cobre todos os aplicativos. A validação em Windows 10/11 ainda está pendente.

## Automated checks

[Windows checks](https://github.com/mauriciiodev/it-automation-toolkit/actions) run syntax parsing and basic execution on a hosted Windows runner. They do not replace testing on Windows 10/11 desktops.

## Safe demonstration

```powershell
.\scripts\New-HealthReport.ps1 -Demo
```

Demo mode uses synthetic data only, with no hardware or service queries. Open the generated HTML file in a browser. Disk bars show free space. Real reports are local and should not be committed or shared without review.

## Limitations

Network diagnostics describe local configuration, not internet reachability. Software inventory is registry-based. No license has been granted for redistribution. Desktop Windows 10/11 validation remains pending.
