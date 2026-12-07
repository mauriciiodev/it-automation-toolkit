#Requires -Version 5.1
[CmdletBinding()]
param([string]$OutputDirectory = (Join-Path (Split-Path $PSScriptRoot -Parent) 'reports'))
$ErrorActionPreference = 'Stop'
$sections = @()
foreach ($name in @('System','Disk','Service')) {
    $data = & (Join-Path $PSScriptRoot "Get-${name}Health.ps1")
    $sections += ($data | ConvertTo-Html -Fragment -PreContent "<h2>$name</h2>" | Out-String)
}
$css = '<style>body{font:16px Segoe UI,sans-serif;background:#111827;color:#e5e7eb;margin:40px}table{border-collapse:collapse;width:100%;margin-bottom:24px}td,th{padding:12px;border:1px solid #374151;text-align:left}th{background:#1f2937}h1,h2{color:#93c5fd}</style>'
New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
$path = Join-Path $OutputDirectory ("health-{0}.html" -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
ConvertTo-Html -Title 'IT Automation Toolkit' -Head $css -Body ('<h1>Windows Health Report</h1><p>Local diagnostic snapshot. Review before sharing.</p>' + ($sections -join '')) | Set-Content -LiteralPath $path -Encoding UTF8
Get-Item -LiteralPath $path
