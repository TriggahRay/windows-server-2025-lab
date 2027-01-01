# 1. Hyper-V and domain setup

[Home](../README.md) | [All screenshots](../screenshots/01-hyper-v-and-domain/README.md)

## Virtual machines

All VMs are Generation 2, use dynamic memory and connect to a private switch named `CampusNet`.

| VM | Startup memory | Purpose |
| --- | --- | --- |
| CUTHealthDC | 4098 MB | Domain controller and DNS |
| CUTHealthRODC | 2048 MB, later 4098 MB | Storage, backup, printing and FSRM |
| CUTHealthSC | 1024 MB | Created, no configuration shown |
| CUTHealthDHCP | 4098 MB | DHCP |
| Client01, Client02 | 1024 MB each | Windows clients |

![CampusNet switch](../screenshots/01-hyper-v-and-domain/01.png)

## Domain controller

1. Renamed the server to `CUTHealthDC`.
2. Disabled IPv6 on the adapter and set `192.168.20.10/24`, with itself as DNS server.
3. Installed AD DS and DNS.
4. Promoted it as the first domain controller of the new forest `CUTHealth.ac.za`.

![Static address](../screenshots/01-hyper-v-and-domain/24.png)
![Prerequisite check passed](../screenshots/01-hyper-v-and-domain/39.png)

The DNS delegation warning is expected, since the lab has no parent `ac.za` zone to delegate from.

## Second server

`CUTHealthRODC` was given `192.168.20.11`, pointed at the DC for DNS, and joined to the domain. The screenshots do not show it being promoted to a read-only domain controller, so it is treated here as a member server.

![Domain join](../screenshots/01-hyper-v-and-domain/59.png)

## Differencing disks

`Server-DIFF.vhdx` and `Client-DIFF.vhdx` were created from the `CUTHealthDC.vhdx` and `Client01.vhdx` disks, then attached to those same VMs.

![Server differencing disk](../screenshots/01-hyper-v-and-domain/46.png)

A parent disk must not change after a child is made from it. The usual approach is to prepare a generalized base image, make it read-only, and give each VM its own child disk. The VM script works that way.
