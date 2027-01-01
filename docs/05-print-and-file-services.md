# 5. Print services and FSRM

[Home](../README.md) | [All screenshots](../screenshots/05-print-and-file-services/README.md)

Everything in this section was done on `CUTHealthRODC`.

## Printer

`AdminPrinter` was added on `LPT1:` with the Generic / Text Only driver and set as the default printer. The screenshots do not show it being shared.

![AdminPrinter added](../screenshots/05-print-and-file-services/08.png)

## File Server Resource Manager

FSRM was installed, then two controls were set up for `C:\SharedData`:

| Control | Setting |
| --- | --- |
| File screen | Active screening, blocks audio and video files |
| Quota | Hard limit of 500 MB, event log warning at 85% |

![File screen](../screenshots/05-print-and-file-services/16.png)
![Quota](../screenshots/05-print-and-file-services/19.png)

The last screenshot was taken before **OK** was clicked, so the saved quota is not shown.

This folder is local to `CUTHealthRODC`. It is not the `SharedData` share on the domain controller from section 2, so these controls do not affect that share.
