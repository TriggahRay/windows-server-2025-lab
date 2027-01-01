# Windows Server 2025 Lab: CUTHealth

A small Windows Server 2025 network built on Hyper-V for a fictional health campus. It covers Active Directory, Group Policy, file permissions, Storage Spaces, backup, DHCP, DNS, printing and file server quotas.

I built the lab through the Windows GUI on 12 November 2025 as university coursework. 
## Network

![Network: CUTHealthDC, CUTHealthRODC, CUTHealthDHCP, CUTHealthSC, Client01 and Client02 connect to the CampusNet private switch.](images/topology.svg)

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

**The scripts have been checked for syntax errors only. They have not been run against a live lab.** Use a disposable environment, because the storage script uses every poolable disk it finds.

Passwords are requested at run time and are not stored in this repository.
