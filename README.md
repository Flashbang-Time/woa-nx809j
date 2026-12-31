<img align="right" src="assets/Redmagic-11-Pro.png" width="248" alt="Illustration of the NX809J showing the Windows PE milestone">

# Windows on REDMAGIC 11 Pro

**NX809J · qwjujube · Snapdragon 8 Elite Gen 5**

[![ARM64](https://img.shields.io/badge/Windows_11-ARM64-0078D4?style=flat-square)](guide/status.md) [![Stage](https://img.shields.io/badge/WinPE-booting-168455?style=flat-square)](guide/status.md)

Windows PE boots on the phone and accepts single-finger input. The full Windows 11 installation reaches a blue screen during early hardware initialization. The next test targets interrupt setup.

> [!CAUTION]
> **Slot B only.** Slot A has been reported to damage the partition table on the test phone. Keep a verified off-device backup and a working recovery path. Never initialize the phone disk when Windows prompts you.

## Get started

- [What works and what still needs testing](guide/status.md)
- [Choose a starting point](guide/installation-selection.md)
- [Diagnose a boot failure](guide/troubleshooting.md)

## Device guides

- [Storage layout and read-only checks](guide/1-partition.md)
- [Windows deployment notes](guide/3-install.md)
- [Android recovery and dual boot](guide/dualboot.md)
- [Touch and driver updates](guide/update.md)
- [Adreno 840 port](guide/gpu.md)
- [Source code, tools and credits](guide/materials.md)

## Development

[UEFI](https://github.com/Flashbang-Time/Mu-Silicium/tree/main/Platforms/ZTE/nx809jPkg) · [Touch driver](https://github.com/Flashbang-Time/nx809j-touch-driver) · [Report a test](https://github.com/Flashbang-Time/woa-nx809j/issues/new/choose)

Maintained by [Flashbang-Time](https://github.com/Flashbang-Time). This independent project is in development. There is no supported daily-use installer yet.
