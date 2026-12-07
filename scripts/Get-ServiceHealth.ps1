#Requires -Version 5.1
[CmdletBinding()]
param([string[]]$Name = @('EventLog','Winmgmt','W32Time'))
foreach ($item in $Name) {
    $service = Get-Service -Name $item -ErrorAction SilentlyContinue
    if ($service) { $service | Select-Object Name, DisplayName, Status } else { [pscustomobject]@{Name=$item; DisplayName='Not found'; Status='Unknown'} }
}
