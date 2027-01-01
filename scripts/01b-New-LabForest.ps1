#Requires -RunAsAdministrator
# Run on: CUTHealthDC, already renamed and restarted. It restarts when finished.
# For the other servers, set the address (.11 and .12) with DNS 192.168.20.10, then:
#   Add-Computer -DomainName CUTHealth.ac.za -NewName <name> -Credential CUTHEALTH\Administrator -Restart
[CmdletBinding()]
param([string]$InterfaceAlias = 'Ethernet')
$ErrorActionPreference = 'Stop'

New-NetIPAddress -InterfaceAlias $InterfaceAlias -IPAddress 192.168.20.10 -PrefixLength 24 | Out-Null
Set-DnsClientServerAddress -InterfaceAlias $InterfaceAlias -ServerAddresses 192.168.20.10

Install-WindowsFeature AD-Domain-Services, DNS -IncludeManagementTools | Out-Null
Install-ADDSForest -DomainName 'CUTHealth.ac.za' -DomainNetbiosName 'CUTHEALTH' -InstallDns `
    -SafeModeAdministratorPassword (Read-Host 'DSRM password' -AsSecureString) -Force
