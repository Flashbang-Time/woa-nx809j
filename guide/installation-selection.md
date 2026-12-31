[Home](../README.md) / Getting started

# Choose a starting point

| Your phone | Recommended next step |
| --- | --- |
| Stock Android | Keep the current layout. Read [project status](status.md) before considering changes. |
| Already in recovery with a modified disk | [Check the layout](1-partition.md) without writing anything. |
| WinPE boots | Record the firmware and driver versions. [Test input](update.md). |
| Windows image already applied | [Check the deployment stage](3-install.md). Avoid another wipe. |
| Recovery screen or blue screen | [Identify the failure](troubleshooting.md) before changing files. |
| Returning to Android | [Review the recovery requirements](dualboot.md). |

## Before any write

Confirm the model is NX809J. Keep copies of your original partition layout, matching Android boot images and personal data off the phone. Establish a recovery path for your particular firmware first. Stop if the slot, disk, model or backup is uncertain.

This project documents a single development layout. It does not supply an automated partitioner, stock ROM, Windows image or universal recovery package.
