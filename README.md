# Windows Server 2025 Lab: CUTHealth

A small Windows Server 2025 network built on Hyper-V for a fictional health campus. It covers Active Directory, Group Policy, file permissions, Storage Spaces, backup, DHCP, DNS, printing and file server quotas.

I built the lab through the Windows GUI on 12 November 2025 as university coursework. The screenshots record that build. The PowerShell scripts were written afterwards to reproduce it and fix the problems listed in [Known issues](#known-issues).

## Network

```mermaid
flowchart TB
    SW["CampusNet<br/>Hyper-V private switch<br/>192.168.20.0/24"]
    DC["CUTHealthDC<br/>192.168.20.10<br/>AD DS, DNS, SharedData"]
    FS["CUTHealthRODC<br/>192.168.20.11<br/>Storage, backup, printer, FSRM"]
    DH["CUTHealthDHCP<br/>192.168.20.12<br/>DHCP"]
    OT["Client01, Client02, CUTHealthSC<br/>VMs created"]
    SW --- DC
    SW --- FS
    SW --- DH
    SW --- OT
```

| Item | Value |
| --- | --- |
| Domain | `CUTHealth.ac.za` (NetBIOS `CUTHEALTH`) |
| Functional level | Windows Server 2025 |
| Server OS | Windows Server 2025 Standard Evaluation, Desktop Experience |
| DHCP scopes | Bloemfontein `192.168.20.1-100`, Welkom `192.168.30.1-200` |

## What I built

| Section | Work | Write-up | Script |
| --- | --- | --- | --- |
| 1 | Hyper-V VMs, new AD forest, differencing disks | [Docs](docs/01-hyper-v-and-domain.md) | [Hosts](scripts/01a-New-LabVMs.ps1), [forest](scripts/01b-New-LabForest.ps1) |
| 2 | OUs, users, groups, Group Policy, share and NTFS permissions | [Docs](docs/02-active-directory-and-gpo.md) | [Script](scripts/02-Set-DirectoryAndShare.ps1) |
| 3 | Storage pool, ReFS and NTFS volumes, deduplication, backup | [Docs](docs/03-storage-and-backup.md) | [Script](scripts/03-Set-StorageAndBackup.ps1) |
| 4 | DHCP role and scopes, DNS host record | [Docs](docs/04-dhcp-and-dns.md) | [Script](scripts/04-Set-DhcpAndDns.ps1) |
| 5 | Printer, file screening, quota | [Docs](docs/05-print-and-file-services.md) | [Script](scripts/05-Set-PrintAndFsrm.ps1) |

Each write-up links to its full set of screenshots.

## Known issues

Reviewing the screenshots showed several places where the build was wrong or has no evidence of completion.

| Area | What the screenshots show | Correction |
| --- | --- | --- |
| DNS | The full name was typed in the host field, giving `portal.cuthealth.ac.za.CUTHealth.ac.za` | Enter only `portal` |
| Backup | Runs every day at 02:00, though the plan was Sundays only | Use a weekly scheduled task that runs `wbadmin` |
| NTFS | T. Moyo has no Allow entries, but `Users` is still on the folder, so access can still come from that group | Stop inheritance and remove `Users`, or add a Deny |
| Group Policy | Settings were saved in a Starter GPO, which is only a template. No linked GPO is shown | Create a GPO and link it |
| RODC | `CUTHealthRODC` joined the domain, but its promotion to a read-only domain controller is not shown | Install AD DS and promote it |
| SharedData | The share is on the DC, while the quota and file screen are on a folder of the same name on `CUTHealthRODC` | Apply FSRM on the server that hosts the share |
| Testing | No client sign-in, DHCP lease or policy result is shown | Test from Client01 |

## Running the scripts

The scripts need Windows Server 2025 evaluation media and a Hyper-V host. Run them in order, in an elevated PowerShell session, on the machine named at the top of each file.

**They have been checked for syntax errors only. They have not been run against a live lab.** Use a disposable environment, because the storage script uses every poolable disk it finds.

Passwords are requested at run time and are not stored in this repository.
