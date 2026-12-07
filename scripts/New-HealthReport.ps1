#Requires -Version 5.1
[CmdletBinding()]
param([switch]$Demo, [string]$OutputDirectory = (Join-Path (Split-Path $PSScriptRoot -Parent) 'reports'))
$ErrorActionPreference = 'Stop'
$sections = @()
$sample = @{System = @([pscustomobject]@{OS="Demo Windows";CPU="Sample CPU";MemoryTotalGB=16;MemoryFreeGB=9;UptimeHours=12}); Disk = @([pscustomobject]@{Drive="C:";TotalGB=512;FreeGB=200;FreePercent=39;Status="OK"}); Service = @([pscustomobject]@{Name="ExampleService";DisplayName="Example Service";Status="Running"})}
$mode = if ($Demo) {"DEMO - synthetic data only"} else {"Local diagnostic snapshot. Review before sharing."}
foreach ($name in @('System','Disk','Service')) {
    $data = if ($Demo) { $sample[$name] } else { & (Join-Path $PSScriptRoot "Get-${name}Health.ps1") }
    if ($name -eq "Disk") {
        foreach ($disk in $data) {
            $pct = [math]::Max(0,[math]::Min(100,[int]$disk.FreePercent))
            $label = [System.Net.WebUtility]::HtmlEncode([string]$disk.Drive)
            $sections += "<p>$label - $pct% free</p><div style=`"background:#374151;height:12px`"><div style=`"background:#60a5fa;height:12px;width:$pct%`"></div></div>"
        }
    }
    $sections += ($data | ConvertTo-Html -Fragment -PreContent "<h2>$name</h2>" | Out-String)
}
$css = '<style>body{font:16px Segoe UI,sans-serif;background:#111827;color:#e5e7eb;margin:40px}table{border-collapse:collapse;width:100%;margin-bottom:24px}td,th{padding:12px;border:1px solid #374151;text-align:left}th{background:#1f2937}h1,h2{color:#93c5fd}</style>'
New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
$path = Join-Path $OutputDirectory ("health-{0}.html" -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
ConvertTo-Html -Title 'IT Automation Toolkit' -Head $css -Body (("<h1>Windows Health Report</h1><p>$mode</p>") + ($sections -join '')) | Set-Content -LiteralPath $path -Encoding UTF8
Get-Item -LiteralPath $path
