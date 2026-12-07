# Scylla

![KernelSU](https://img.shields.io/badge/KernelSU-Supported-green)
![Magisk](https://img.shields.io/badge/Magisk-Supported-blue)
![Version](https://img.shields.io/badge/version-v1.2-orange)

**Scylla** is a lightweight Android rooting module for **KernelSU** and **Magisk** that extracts essential system libraries and system APKs directly to your internal storage. 

Designed for security researchers, reverse engineers, and pentesters, this module automates the tedious process of pulling core system files (like `libc.so`, `libc++.so`, and `framework-res.apk`) making it easier to conduct CVE research, vulnerability scanning, and APK decompilation.

## Features

- **Targeted Library Dump:** Extracts only the critical native libraries (`libc.so`, `libc++.so`, `libm.so`, `libdl.so`, `liblog.so`, `linker`) from both `/system/lib` and `/system/lib64`, saving precious storage space.
- **System APK Extraction:** Copies key system packages for reversing:
  - `framework-res.apk`
  - Privileged system apps from `/system/priv-app/`
  - Vendor-specific apps from `/vendor/app/`
- **Clean Installation Log:** Provides a transparent, step-by-step log during installation using KernelSU/Magisk `ui_print`.
- **Built-in Soft Reboot:** Prompts the user to press **VOL+** at the end of the installation to perform a soft reboot (`setprop ctl.restart zygote`) without losing the temporary root.
- **Zero System Modification:** Operates completely in user space. No system partitions are modified, ensuring absolute safety against bootloops.

## Output Location

All extracted files are saved to:
/sdcard/Scylla_Dump/


## Installation

1. Download the latest `Scylla.zip` from the [Releases](https://github.com/yourusername/Scylla/releases) page.
2. Open the **KernelSU** or **Magisk** app.
3. Go to the **Modules** tab.
4. Select **Install from storage** and choose the `Scylla.zip` file.
5. Wait for the installation log to finish.
6. Press **Volume Up (VOL+)** when prompted to apply changes via soft reboot.

## Building from Source

If you want to build or modify the module yourself, you only need `module.prop` and `customize.sh`. Use any standard zip utility (or Termux):

```bash
zip -r Scylla.zip module.prop customize.sh

Disclaimer

This module is intended for educational purposes and authorized security testing on your own devices. The author (genksome) is not responsible for any misuse or damage caused by this tool.

Author

genksome 
Feel free to open an issue or submit a pull request if you want to contribute!
