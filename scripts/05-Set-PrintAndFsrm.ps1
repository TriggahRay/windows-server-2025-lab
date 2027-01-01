#Requires -RunAsAdministrator
# Run on: the server that hosts SharedData (CUTHealthDC in script 02)
$ErrorActionPreference = 'Stop'

Add-PrinterDriver -Name 'Generic / Text Only'
Add-Printer -Name AdminPrinter -DriverName 'Generic / Text Only' -PortName 'LPT1:'

Install-WindowsFeature FS-Resource-Manager -IncludeManagementTools | Out-Null
$path = 'C:\SharedData'
New-FsrmFileScreen -Path $path -Template 'Block Audio and Video Files' | Out-Null

$action = New-FsrmAction -Type Event -EventType Warning `
    -Body '[Source Io Owner] passed [Quota Threshold]% of the quota on [Quota Path].'
$threshold = New-FsrmQuotaThreshold -Percentage 85 -Action $action
New-FsrmQuota -Path $path -Size 500MB -Threshold $threshold | Out-Null
