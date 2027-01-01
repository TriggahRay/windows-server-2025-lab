#Requires -RunAsAdministrator
# Run on: CUTHealthDC
$ErrorActionPreference = 'Stop'
Import-Module ActiveDirectory, GroupPolicy

$domain = 'DC=CUTHealth,DC=ac,DC=za'
$password = Read-Host 'Initial password for the lab users' -AsSecureString
$people = @(
    @{ OU = 'Research';       Initials = 'A'; Surname = 'Smith' }
    @{ OU = 'Administration'; Initials = 'L'; Surname = 'Nkosi' }
    @{ OU = 'Clinical';       Initials = 'T'; Surname = 'Moyo' }
)
foreach ($p in $people) {
    $ou = "OU=$($p.OU),$domain"
    $sam = $p.Initials + $p.Surname
    New-ADOrganizationalUnit -Name $p.OU -Path $domain
    New-ADGroup -Name "$($p.OU)-Staff" -GroupScope Global -Path $ou
    New-ADUser -Name "$($p.Initials). $($p.Surname)" -Initials $p.Initials -Surname $p.Surname `
        -SamAccountName $sam -UserPrincipalName "$sam@CUTHealth.ac.za" -Path $ou `
        -AccountPassword $password -ChangePasswordAtLogon $true -Enabled $true
    Add-ADGroupMember -Identity "$($p.OU)-Staff" -Members $sam
}
New-ADGroup -Name 'IT-Support' -GroupScope Global -Path $domain
Add-ADGroupMember -Identity 'IT-Support' -Members ASmith, LNkosi

# A real, linked GPO. A Starter GPO on its own applies to nothing.
$gpo = 'USB and Desktop Background'
New-GPO -Name $gpo | Out-Null
Set-GPRegistryValue -Name $gpo -Key 'HKLM\Software\Policies\Microsoft\Windows\RemovableStorageDevices' `
    -ValueName 'Deny_All' -Type DWord -Value 1 | Out-Null
Set-GPRegistryValue -Name $gpo -Key 'HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop' `
    -ValueName 'NoChangingWallPaper' -Type DWord -Value 1 | Out-Null
New-GPLink -Name $gpo -Target $domain | Out-Null

# Clinical-Staff is left out on purpose. With inheritance removed, no entry means no access.
$path = 'C:\SharedData'
New-Item -ItemType Directory -Path $path -Force | Out-Null
icacls $path /inheritance:r /grant 'SYSTEM:(OI)(CI)F' 'BUILTIN\Administrators:(OI)(CI)F' `
    'CUTHEALTH\Research-Staff:(OI)(CI)F' 'CUTHEALTH\Administration-Staff:(OI)(CI)RX'
if ($LASTEXITCODE -ne 0) { throw 'icacls failed' }
New-SmbShare -Name SharedData -Path $path -FullAccess 'BUILTIN\Administrators' `
    -ChangeAccess 'CUTHEALTH\Research-Staff' -ReadAccess 'CUTHEALTH\Administration-Staff' | Out-Null
