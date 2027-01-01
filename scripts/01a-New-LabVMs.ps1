#Requires -RunAsAdministrator
# Run on: the Hyper-V host
# The base disks must be generalized (sysprep) Generation 2 images. They become
# read-only parents, and each VM gets its own differencing disk.
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$ServerBaseVhdx,
    [Parameter(Mandatory)][string]$ClientBaseVhdx,
    [string]$VhdPath = (Get-VMHost).VirtualHardDiskPath
)
$ErrorActionPreference = 'Stop'

if (-not (Get-VMSwitch -Name CampusNet -ErrorAction SilentlyContinue)) {
    New-VMSwitch -Name CampusNet -SwitchType Private | Out-Null
}

foreach ($base in $ServerBaseVhdx, $ClientBaseVhdx) {
    Set-ItemProperty -Path $base -Name IsReadOnly -Value $true
}

$vms = @(
    @{ Name = 'CUTHealthDC';   Memory = 4GB; Base = $ServerBaseVhdx }
    @{ Name = 'CUTHealthRODC'; Memory = 4GB; Base = $ServerBaseVhdx }
    @{ Name = 'CUTHealthDHCP'; Memory = 4GB; Base = $ServerBaseVhdx }
    @{ Name = 'Client01';      Memory = 4GB; Base = $ClientBaseVhdx }
    @{ Name = 'Client02';      Memory = 4GB; Base = $ClientBaseVhdx }
)
foreach ($vm in $vms) {
    $disk = Join-Path $VhdPath "$($vm.Name).vhdx"
    New-VHD -Path $disk -ParentPath $vm.Base -Differencing | Out-Null
    New-VM -Name $vm.Name -Generation 2 -MemoryStartupBytes $vm.Memory -VHDPath $disk -SwitchName CampusNet | Out-Null
    Set-VMMemory -VMName $vm.Name -DynamicMemoryEnabled $true
}

# Data disks for the storage pool in section 3
foreach ($gb in 25, 35, 45) {
    $disk = Join-Path $VhdPath "${gb}GBJBOD.vhdx"
    New-VHD -Path $disk -Fixed -SizeBytes ($gb * 1GB) | Out-Null
    Add-VMHardDiskDrive -VMName CUTHealthRODC -ControllerType SCSI -Path $disk
}
