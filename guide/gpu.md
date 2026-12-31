[Home](../README.md) / Graphics

# Adreno 840v2

The boot framebuffer works. Windows hardware acceleration remains untested. The [NX789J graphics stack](https://github.com/devnotcc/nx789j-woa/tree/f5885a9477664565beb4b4d275856faaeddc98d6/gpu) is a source reference for this port.

| Property | NX789J reference | NX809J saved stock tree and KGSL |
| --- | --- | --- |
| GPU | Adreno 830 | Adreno 840v2, Gen 8.2.1 |
| Chip ID | 0x44050001 reported by driver | 0x44050A01 |
| Firmware family | gen80000 | gen80200 |
| Graphics memory (GMEM) | 12 MiB default in Mesa patch | 18 MiB in KGSL |
| GPU register base | 0x03D00000 | 0x03D00000 |
| GPU SMMU base | 0x03DA0000 | 0x03DA0000 |

## First porting tasks

- Parse the A840 GMU firmware offline. The reference file contains two one-byte capability records. The [A830 loader](https://github.com/devnotcc/nx789j-woa/blob/f5885a9477664565beb4b4d275856faaeddc98d6/drivers/nxgpu/nxgpu.c#L485-L516) assumes word-aligned payload lengths. Handle capability records separately and retain bounds checks on all payloads.
- Derive power, clock, bus, context-bank and initialization tables from NX809J data. Verify each register range before hardware testing.
- Report the actual GPU identity and slice configuration to Mesa. Check the [driver identity field](https://github.com/devnotcc/nx789j-woa/blob/f5885a9477664565beb4b4d275856faaeddc98d6/drivers/nxgpu/live.inc#L1282) and the [Mesa interface](https://github.com/devnotcc/nx789j-woa/blob/f5885a9477664565beb4b4d275856faaeddc98d6/gpu/patches/mesa-nx789j.patch#L6876-L6880).
- Validate rendering off-screen before enabling display updates. Preserve the boot framebuffer for diagnostics.

Do not install NX789J graphics binaries or reuse its panel commands. No GPU driver or Qualcomm firmware is distributed here.
