[Home](../README.md) / Touch and driver testing

# Synaptics S3910V touch

| Combination | What it establishes |
| --- | --- |
| UEFI 0.5.6 + driver 0.5.1 | Power and SPI communication succeeded. Finger reports reached the driver. |
| UEFI 0.5.6 + 0.5.7 mouse mode | One-finger taps and drags worked in WinPE. |
| Native 0.5.8 | Ten-contact reporting passed simulated tests. On-device confirmation is pending. |

## Test an existing build

1. Record the UEFI banner, driver version and environment. WinPE and installed Windows can load different drivers.
2. Check for the controller ID frame and both power rails ready. Record any SPI or HID failure before trying a different driver.
3. In mouse mode, tap the corners and drag diagonally. Confirm the pointer follows the finger and releases when lifted.
4. In native mode, follow the [Touch Check guide](https://github.com/Flashbang-Time/nx809j-touch-driver/blob/main/docs/testing.md). Increase the number of fingers gradually. Record the peak simultaneous contacts and any dropped releases.

A rising frame counter alone does not establish usable input. Keep the known working mouse-mode package available while testing.

## Offline driver inventory

After verifying the phone Windows volume letter, use DISM to list its existing third-party packages. This example assumes `W:` is the offline phone installation.

```bat
dism /Image:W:\ /Get-Drivers /Format:Table
```

Keep driver changes separate from firmware tests. Avoid recursive injection of other devices' packages. See the [NX809J driver repository](https://github.com/Flashbang-Time/nx809j-touch-driver) for build prerequisites and package details.
