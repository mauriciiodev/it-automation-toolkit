#Requires -Version 5.1
[CmdletBinding()]
param()
Get-NetIPConfiguration -ErrorAction Stop | ForEach-Object {
    [pscustomobject]@{
        Interface = $_.InterfaceAlias
        IPv4 = ($_.IPv4Address.IPAddress -join ', ')
        Gateway = ($_.IPv4DefaultGateway.NextHop -join ', ')
        DNS = ($_.DNSServer.ServerAddresses -join ', ')
    }
}
