# 4. DHCP and DNS

[Home](../README.md) | [All screenshots](../screenshots/04-dhcp-and-dns/README.md)

## DHCP server

`CUTHealthDHCP` was given `192.168.20.12`, joined to the domain, and had the DHCP role installed. The server was then authorized in Active Directory.

| Scope | Range | Exclusions |
| --- | --- | --- |
| Bloemfontein | `192.168.20.1-100` | `192.168.20.10-23` |
| Welkom | `192.168.30.1-200` | None shown |

The exclusion covers the three servers and the address used for the portal record. Bloemfontein clients receive `192.168.20.10` as their DNS server.

![Bloemfontein exclusions](../screenshots/04-dhcp-and-dns/14.png)
![DHCP authorization](../screenshots/04-dhcp-and-dns/22.png)

`CampusNet` only carries `192.168.20.0/24`. Serving the Welkom scope would need a router between the networks and a DHCP relay agent.

## DNS

The zone holds host records for all three servers.

![DNS zone](../screenshots/04-dhcp-and-dns/24.png)

A host record for the portal was then entered with address `192.168.20.20`.

![Portal record](../screenshots/04-dhcp-and-dns/26.png)

The FQDN preview in this screenshot shows the mistake: DNS Manager adds the zone name itself, so the result is `portal.cuthealth.ac.za.CUTHealth.ac.za`. The name field should contain only `portal`.
