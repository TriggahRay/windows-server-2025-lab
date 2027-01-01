# 3. Storage Spaces, deduplication and backup

[Home](../README.md) | [All screenshots](../screenshots/03-storage-and-backup/README.md)

Everything in this section was done on `CUTHealthRODC`.

## Storage pool

Three fixed-size virtual disks of 25, 35 and 45 GB were attached and combined into `CUTHealth Storage Pool`. The pool has 103 GB usable from 105 GB raw.

![Pool disks](../screenshots/03-storage-and-backup/22.png)

| Volume | Drive | Size | Layout | Provisioning | File system |
| --- | --- | --- | --- | --- | --- |
| DataVol | E: | 70 GB | Simple | Thin | ReFS |
| LogsVol | F: | 20 GB | Mirror | Fixed | NTFS |

`LogsVol` uses 40 GB of pool space because it is mirrored.

![Volumes](../screenshots/03-storage-and-backup/56.png)

## Deduplication

Data Deduplication was installed and enabled on `DataVol` with the general purpose file server profile, for files older than three days. Savings were 0% because the volume was empty.

![Deduplication enabled](../screenshots/03-storage-and-backup/58.png)

## Backup

A full server backup was scheduled daily at 02:00, stored on the `LogsVol` disk.

![Backup schedule created](../screenshots/03-storage-and-backup/70.png)
