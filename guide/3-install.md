[Home](../README.md) / [Getting started](installation-selection.md) / Windows

# Windows deployment notes

The development phone reached Windows Boot Manager and later a kernel stop. A verified path through Windows setup is still pending. This page helps identify how far an existing test reached.

| Milestone | What to check |
| --- | --- |
| Recovery | [Inspect the device and partition layout](1-partition.md). |
| USB storage | Confirm the PC sees the intended phone volumes. A CRC error is a transport failure. Stop writes. |
| Image applied | DISM must report success. Verify the offline Windows directory and ARM64 loader. |
| Boot files created | Verify the phone's EFI files and inspect the offline BCD. |
| Kernel startup | Photograph the first error or setup screen. [Identify the boot stage](troubleshooting.md). |

## Inspect an existing deployment

Only if the **phone** Windows volume is already mounted as `W:` and the **phone** FAT32 volume as `S:`, use these read-only commands in Command Prompt. Substitute the actual letters after checking the volumes. Never use your PC's system partition.

```bat
dir W:\Windows\System32\winload.efi
dir S:\EFI\Microsoft\Boot\bootmgfw.efi
bcdedit /store S:\EFI\Microsoft\Boot\BCD /enum all
```

Check the loader path, device and osdevice. Boot entries created through a synthetic USB disk may identify a different partition than the phone sees at boot. Record the bridge mode alongside the BCD output. Remove personal identifiers before sharing.

If Windows has already reached STOP 0x5C, preserve the current image for diagnosis. Reapplying Windows would erase useful evidence. Eject the exported volumes and end the bridge before restarting.
