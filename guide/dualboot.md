[Home](../README.md) / Android and recovery

# Returning to Android

**Automatic dual boot has not been validated.** The current test setup uses slot B for both Android and experimental UEFI. Selecting slot A as a shortcut risks the GPT on the development phone.

1. Save any boot error and record the firmware build. Finish disk operations and eject all phone volumes before shutting down the USB bridge.
2. Check whether the original Android boot image is still in place. If it is, use the normal recovery reboot to System with slot B active.
3. If UEFI replaced `boot_b`, a normal reboot can launch UEFI again. Restore only from your verified device-specific backup with the recovery method already tested for that firmware. Confirm the associated Android partitions still match the backup before restoring anything.
4. If the backup, slot or partition layout is uncertain, stop and request a review. Include the model, stock build and last successful boot.

Restoring Android boot and reclaiming Windows storage are separate tasks. Keep the Windows partitions intact until Android is stable and all data is backed up. A generic repartition or uninstall script is unsafe across storage variants.
