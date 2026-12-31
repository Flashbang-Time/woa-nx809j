[Home](../README.md) / [Getting started](installation-selection.md) / Storage

# Check an existing layout

> [!WARNING]
> The reference phone has 1 TB of storage and 4096-byte logical sectors. These measurements are for comparison only. Reusing the boundaries on a different device can destroy Android data.

From a connected PC with ADB in TWRP, run these read-only checks individually.

```sh
adb shell getprop ro.bootmode
adb shell getprop ro.boot.slot_suffix
adb shell readlink -f /dev/block/by-name/userdata
adb shell blockdev --getss /dev/block/sda
adb shell blockdev --getsize64 /dev/block/sda
adb shell cat /proc/partitions
adb shell cat /proc/mounts
adb shell ls -l /sys/class/block/sda12/holders/
```

The test session reported `recovery`, slot `_b` and userdata on `sda12`. Stop if these differ. If a device-mapper holder is present, a partition can remain busy even when its mount has disappeared.

| Test partition | Purpose | Bytes |
| --- | --- | ---: |
| sda12 | Android userdata | 195030941696 |
| sda13 | FAT32 boot files | 1000341504 |
| sda14 | Windows NTFS | 803239624704 |

If a trusted copy of Parted is already available in recovery, use its `unit s print` view to inspect the partition names and sector sizes. Do not select any repair prompts.

**A USB view can differ from the physical disk.** The two-volume bridge presents separate disks to the PC. A real-GPT bridge should show the original partition map. Do not use DiskPart clean, initialize, convert, or create nested partitions on either export. Never mount a volume locally while exporting it for writes.

[Next — deployment notes](3-install.md)
