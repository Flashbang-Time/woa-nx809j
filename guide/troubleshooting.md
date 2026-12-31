[Home](../README.md) / Troubleshooting

# Identify the first failure

| Symptom | Next check |
| --- | --- |
| Disk looks unallocated or asks to initialize | Cancel. Verify bridge mode, logical sector size and [phone layout](1-partition.md). |
| CRC error when reading both USB disks | Stop writes. Check the bridge and recovery-side reads before any filesystem repair. |
| USB controller busy at nxbridge/UDC | In recovery, check `adb shell cat /config/usb_gadget/g1/UDC`. An active gadget may still own the controller. |
| Recovery 0xc000000e at winload.efi | [Inspect the phone BCD and loader files](3-install.md). |
| 056C AMU WORKAROUND APPLIED followed by STOP 0x5C | Collect all four parameters and the installed kernel build if available. |
| Finger frames but no usable pointer | [Check the driver mode and coordinates](update.md). |

## STOP 0x5C

Microsoft calls this [HAL_INITIALIZATION_FAILED](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/bug-check-0x5c--hal-initialization-failed). The code alone cannot establish the failing component. An early crash may leave no dump.

From the repository root in PowerShell, enter only the four values shown after the stop code, in order. The helper works offline. If the screen lacks parameters, report the exact text you have instead.

```powershell
$values = Read-Host "Four hexadecimal parameters separated by spaces"
.\tools\Read-Stop5C.ps1 -Screen5C $values
```

Hints come from two reference ARM64 kernels, Pro 26100.10248 and WinPE 28000.1. Preserve the exact numbers even if the helper suggests a cause.

### Why test 056E?

With simulated stale interrupt settings, both reference kernels could reach STOP 0x5C with P1 `33636947`, P2 `1001` and P3 `70` or `78`. Omitting the ITS descriptor avoided that path in emulation. The actual phone parameters are unknown. The [related NX789J failure](https://github.com/devnotcc/nx789j-woa/blob/f5885a9477664565beb4b4d275856faaeddc98d6/PLAN.md#L340-L346) had a different stop code.

Compare [test builds](status.md) one change at a time. Include the firmware label, Windows build, last successful step, and any visible error. Redact personal information from screenshots.
