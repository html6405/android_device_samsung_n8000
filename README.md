# LineageOS 23.2 for Samsung Galaxy Note 10.1 3G (GT-N8000)

Unofficial Android 16 experimental build for **GT-N8000** (`p4noterf` / `p4noterfxx`). Earlier bring-up used a 32 GB unit. Other Galaxy Note 10.1 variants require their own packages.

## Downloads

- [December 26, 2026 release • build `1798279906`](https://github.com/html6405/android_device_samsung_n8000/releases/tag/lineage-23.2-20261226)
- [ROM ZIP](https://github.com/html6405/android_device_samsung_n8000/releases/download/lineage-23.2-20261226/lineage-23.2-20261226-HTML6405-n8000.zip) • [SHA-256 file](https://github.com/html6405/android_device_samsung_n8000/releases/download/lineage-23.2-20261226/lineage-23.2-20261226-HTML6405-n8000.zip.sha256)
- [Changelog](CHANGELOG.md) • [Previous releases](https://github.com/html6405/android_device_samsung_n8000/releases)

`lineage-23.2-20261226-HTML6405-n8000.zip` • 684,025,375 bytes

SHA-256 `3fa564ad909cfa80c4a01489e33a2bcc7c54170de78bc01f2d05798a0aaad218`

## Installation

This build requires **2 GiB SYSTEM, 152 MiB CACHE and a 524,288,000-byte vendor partition**, with a compatible custom recovery. The ROM ZIP assumes this layout already exists; it does not change the partition table. Do not flash it onto an unprepared stock layout. For devices that need the layout changed, use the separate [Exynos4 System 2 GiB repartitioner](https://github.com/html6405/exynos4-repartition/releases) and read its device-specific support notes first. The repartitioner is a separate, potentially destructive operation and is not part of routine ROM updates. Its N8000 profile has been tested on 16 GB and 32 GB units; this ROM has only been tested on one 32 GB N8000.

1. Back up your files, EFS and the current installation independently. Confirm the model, physical partition sizes and recovery compatibility.
2. Download the ZIP and its checksum into the same folder. Run `sha256sum -c lineage-23.2-20261226-HTML6405-n8000.zip.sha256` before flashing.
3. For an update from build `1797886056`, flash the full ZIP in compatible TWRP without wiping data. Reboot and check the installed build number, SIM and add-ons. This was the upgrade path tested here.
4. For a fresh install, follow the clean-install procedure for your current partition layout. Boot the Vanilla ROM fully once before returning to legacy TWRP for any optional microG installation. Back up before changing ROMs. Stock migration was not tested on this ZIP.

## Calls and USB

- In a cellular call, volume now follows the selected output. Switching between the speaker and the analog dock reapplies the current call level.
- On GT-N8000, the lowest speaker and analog dock steps reduce the modem downlink by up to 12 dB. The highest step keeps the original gain. The adjustment resets when the call ends.
- Enabled the legacy USB transport option for GT-N8000 userdebug builds so ADB can restart as root with SELinux Enforcing.

- Updated from build `1797886056` in TWRP without wiping data. Verified the ZIP checksum on the tablet, read back BOOT, checked that recovery was unchanged and booted with SELinux Enforcing.
- After restarting with a SIM, the tester confirmed audible volume control on both the speaker and the analog dock during a cellular call. The audio log showed all five gain levels on each route and a return to the speaker after undocking.
- Switched ADB from shell to root and back with the same boot ID. ADB required authorization after the root restart. Three MTP-to-ADB-only round trips succeeded without unplugging the cable. This checks USB mode switching. File transfer needs separate validation.

## Known issues and test limits

**Media playback on an empty dock:** Docking during video playback can send sound to the analog dock even when nothing is plugged into its headphone jack. If the tablet falls silent, undock to use the built-in speakers. The call-volume changes apply only to calls.

USB detection can be delayed after a restart. If ADB shows `unauthorized`, unlock the tablet and check the debugging prompt. Legacy recovery may have trouble reading adopted storage. Historical graphics and USB stability issues remain under observation. Earlier builds were tested with Wi-Fi, GPS, S Pen, video playback and Bluetooth calls. These checks were not repeated on this ZIP.

This experimental userdebug ROM includes KernelSU and privileged debugging support. SELinux is Enforcing. The legacy kernel and vendor components have security limitations, and KernelSU full UID checks are disabled. Keep debugging off outside testing.

## Optional apps

The ROM ships Vanilla. Choose one supported [Exynos4 microG package](https://github.com/html6405/exynos4-microg-installer/releases) for your ROM and device if needed. Companion and the original Play Store are separate choices. Check the release notes for available SYSTEM space and update support. Verify add-ons after every upgrade.

## WebView compatibility

The shared Exynos4 tree supplies `exynos4_webview_gles2`. Chromium's GPU-info collector requests ES3 and disables version fallback; Mali-400 only provides ES2. Enabling fallback prevents WebView from incorrectly forcing bitmap rendering and hiding normal video layers.

The shared tree carries the equivalent source patch plus a strict transformation for the verified ARM WebView **156.0.8078.47**. It checks the complete library hashes and instruction context, preserves APK layout, and signs the result normally. An unknown bundled WebView revision intentionally fails the build until compatibility is reviewed.

Later app-store/manual provider updates are not patched by this build step. An unpatched replacement provider can bring the video issue back. Carrying the source fix in a maintained WebView source build is the preferred long-term path.

## Sources and building

The [release source archive](https://github.com/html6405/android_device_samsung_n8000/releases/tag/lineage-23.2-20261226) provides the pinned manifest, additional repositories, build-time patches and kernel configuration. Use the listed revisions for this build. You also need the matching proprietary files and platform changes.

Key shared trees:

- [n80xx-common](https://github.com/html6405/android_device_samsung_n80xx-common/tree/lineage-23.2)
- [smdk4412-common](https://github.com/html6405/android_device_samsung_smdk4412-common/tree/lineage-23.2)
- [Exynos4 kernel](https://github.com/html6405/android_kernel_samsung_smdk4412/tree/lineage-23.2)

With the matching LOS 23.2 tree, platform forks and vendor files in place:

```sh
source build/envsetup.sh
lunch lineage_n8000-bp4a-userdebug
make -j8 bacon
```

Please report the exact model/build, reproduction steps and sanitized logs. EFS backups, IMEI/IMSI and personal location data must stay private.

## Original device-tree notice

Copyright (C) 2012 The CyanogenMod Project

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

## Optional KernelSU Manager

The ROM includes KernelSU. The manager is distributed separately. Check the kernel interface and 32-bit ARM compatibility before choosing a [manager release](https://github.com/backslashxx/KernelSU/releases). The USB root test above exercises ADB. App root grants require separate validation.
