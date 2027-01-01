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

`DataVol` has no protection against a disk failure. `LogsVol` uses 40 GB of pool space because it is mirrored.

![Volumes](../screenshots/03-storage-and-backup/56.png)

## Deduplication

Data Deduplication was installed and enabled on `DataVol` with the general purpose file server profile, for files older than three days. Savings were 0% because the volume was empty.

![Deduplication enabled](../screenshots/03-storage-and-backup/58.png)

## Backup

A full server backup was scheduled for 02:00, stored on the `LogsVol` disk.

![Backup schedule created](../screenshots/03-storage-and-backup/70.png)

Three limits of this setup:

- The wizard schedules by time of day only, so this backup runs **daily**. A Sunday-only run needs Task Scheduler.
- Choosing a dedicated backup disk reformats it, so `F:` stops being a normal volume.
- The backup sits in the same storage pool as `DataVol`. A real deployment needs a copy on separate storage.
