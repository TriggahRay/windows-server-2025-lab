# 2. Active Directory, Group Policy and permissions

[Home](../README.md) | [All screenshots](../screenshots/02-active-directory-and-gpo/README.md)

## OUs, users and groups

| OU | User | In IT-Support |
| --- | --- | --- |
| Research | A. Smith (`ASmith`) | Yes |
| Administration | L. Nkosi (`LNkosi`) | Yes |
| Clinical | T. Moyo (`TMoyo`) | No |

`IT-Support` is a global security group. The users are fictional.

![Organizational units](../screenshots/02-active-directory-and-gpo/06.png)
![IT-Support members](../screenshots/02-active-directory-and-gpo/21.png)

## Group Policy

Two settings were enabled in a Starter GPO named `USB & DESKTOP BACKGROUND GPO`:

- Computer Configuration: **All Removable Storage classes: Deny all access**
- User Configuration: **Prevent changing desktop background**

![Removable storage blocked](../screenshots/02-active-directory-and-gpo/30.png)
![Desktop background locked](../screenshots/02-active-directory-and-gpo/34.png)

A Starter GPO has no effect until a GPO is created from it and linked. The script creates a normal GPO and links it to the domain.

## Shared folder

`C:\SharedData` is shared as `\\CUTHEALTHDC\SharedData`.

| User | NTFS permission set |
| --- | --- |
| A. Smith | Full control |
| L. Nkosi | Read & execute |
| T. Moyo | No Allow boxes ticked |

![A. Smith permissions](../screenshots/02-active-directory-and-gpo/51.png)
![T. Moyo permissions](../screenshots/02-active-directory-and-gpo/54.png)

Permissions cannot be assigned to an OU, so they were assigned to the users. A security group per department would scale better, and the script uses that.

Clearing the Allow boxes does not block T. Moyo, because the built-in `Users` group is still on the folder. The script removes inherited access instead.
