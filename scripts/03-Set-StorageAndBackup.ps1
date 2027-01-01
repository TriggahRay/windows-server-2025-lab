#Requires -RunAsAdministrator
# Run on: CUTHealthRODC
# WARNING: adds every poolable disk on this machine to the storage pool.
$ErrorActionPreference = 'Stop'

Install-WindowsFeature FS-Data-Deduplication, Windows-Server-Backup -IncludeManagementTools | Out-Null

$pool = 'CUTHealth Storage Pool'
$disks = @(Get-PhysicalDisk -CanPool $true)
if ($disks.Count -ne 3) { throw "Expected 3 poolable disks, found $($disks.Count)." }
$subsystem = Get-StorageSubSystem -FriendlyName 'Windows Storage*'
New-StoragePool -FriendlyName $pool -StorageSubSystemUniqueId $subsystem.UniqueId -PhysicalDisks $disks | Out-Null

function New-LabVolume($Name, $Size, $Layout, $Provisioning, $FileSystem, $Letter) {
    New-VirtualDisk -StoragePoolFriendlyName $pool -FriendlyName $Name -Size $Size `
        -ResiliencySettingName $Layout -ProvisioningType $Provisioning |
        Get-Disk | Initialize-Disk -PartitionStyle GPT -PassThru |
        New-Partition -DriveLetter $Letter -UseMaximumSize |
        Format-Volume -FileSystem $FileSystem -NewFileSystemLabel $Name -Confirm:$false | Out-Null
}
New-LabVolume DataVol 70GB Simple Thin ReFS E
New-LabVolume LogsVol 20GB Mirror Fixed NTFS F

Enable-DedupVolume -Volume 'E:' -UsageType Default | Out-Null

# The backup wizard can only schedule daily, so Task Scheduler runs it on Sundays.
$action = New-ScheduledTaskAction -Execute 'wbadmin.exe' `
    -Argument 'start backup -backupTarget:F: -include:C:,E: -allCritical -systemState -vssFull -quiet'
$trigger = New-ScheduledTaskTrigger -Weekly -DaysOfWeek Sunday -At '02:00'
Register-ScheduledTask -TaskName 'Weekly server backup' -Action $action -Trigger $trigger `
    -User 'SYSTEM' -RunLevel Highest | Out-Null
