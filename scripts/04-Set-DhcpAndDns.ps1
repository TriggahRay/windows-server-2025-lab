#Requires -RunAsAdministrator
# Run on: CUTHealthDHCP, as a domain administrator
$ErrorActionPreference = 'Stop'

Install-WindowsFeature DHCP, RSAT-DNS-Server -IncludeManagementTools | Out-Null
Add-DhcpServerSecurityGroup
Restart-Service DHCPServer
Add-DhcpServerInDC -DnsName 'cuthealthdhcp.cuthealth.ac.za' -IPAddress 192.168.20.12

Add-DhcpServerv4Scope -Name Bloemfontein -StartRange 192.168.20.1 -EndRange 192.168.20.100 -SubnetMask 255.255.255.0
Add-DhcpServerv4ExclusionRange -ScopeId 192.168.20.0 -StartRange 192.168.20.10 -EndRange 192.168.20.23
Add-DhcpServerv4Scope -Name Welkom -StartRange 192.168.30.1 -EndRange 192.168.30.200 -SubnetMask 255.255.255.0
Set-DhcpServerv4OptionValue -DnsDomain 'CUTHealth.ac.za' -DnsServer 192.168.20.10

# Only the host part: DNS adds the zone name.
Add-DnsServerResourceRecordA -ComputerName CUTHealthDC -ZoneName 'CUTHealth.ac.za' -Name portal -IPv4Address 192.168.20.20
