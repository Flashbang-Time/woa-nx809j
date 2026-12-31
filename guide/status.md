[Home](../README.md) / Project status

# Hardware and boot status

**Last reported full Windows result** is STOP `0x0000005C` after the 056C AMU message. A successful image deployment alone does not establish a working Windows storage driver.

| Feature | State | Evidence |
| --- | --- | --- |
| UEFI and display | ✅ Working | On-device boot text and WinPE command prompt |
| Windows PE ARM64 | ✅ Working | Reached an interactive session |
| Single-finger input | ✅ Working in PE | Touch handoff 0.5.6 and mouse-mode driver 0.5.7 |
| Native ten-contact touch | 🧪 Test build | 0.5.8 has simulated contact tests. Physical multitouch pending |
| Recovery USB storage | 🟡 Partial | Deployment succeeded through the partition bridge. Real-GPT handoff needs confirmation |
| Full Windows 11 | ❌ Blocked | HAL initialization failure on 056C |
| Native UFS under full Windows | ⬜ Unknown | No successful desktop boot recorded |
| USB host | ⬜ Unknown | Preboot snapshot showed device role |
| Adreno 840 graphics | 🧪 Research | [Hardware comparison](gpu.md) |
| Buttons, charging, battery and sleep | ⬜ Unknown | No confirmed Windows results |
| Wi-Fi, Bluetooth, audio, cameras and cellular | ⬜ Unknown | No confirmed Windows results |

## Firmware tests

| Build | Difference | Result |
| --- | --- | --- |
| 056C | Automatic AMU workaround | Applied on the phone, followed by STOP 0x5C |
| 056D | Corrected GIC CPU interface numbers and SMMU interrupt flags | Offline checks only |
| 056E | 056D with the ITS entry omitted from the MADT | Offline checks only |

Only a 056D versus 056E test isolates the interrupt translation service change. Keep the same Windows image, BCD and drivers. Record the first screen after the AMU message. See [troubleshooting](troubleshooting.md).
