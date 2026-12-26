# Samsung Galaxy Note 10.1 (3G) — GT-N8000

Unofficial **LineageOS 21 / Android 14** for the GT-N8000, maintained by [html6405](https://github.com/html6405). The recovery installer accepts `c0`, `p4noterf`, `p4noterfxx`, `n8000` and `GT-N8000`. **GT-N8010, GT-N8013 and GT-N8020 need different ROMs.** The LineageOS 23.2 packages in the same archive are for a different Android version.

## December 25, 2026 release

- [Release notes](https://github.com/html6405/android_device_samsung_n8000/releases/tag/21.0-20261225-n8000) · [Download the ROM](https://github.com/html6405/android_device_samsung_n8000/releases/download/21.0-20261225-n8000/21.0-20261225-HTML6405-n8000.zip) · [SHA-256 file](https://github.com/html6405/android_device_samsung_n8000/releases/download/21.0-20261225-n8000/21.0-20261225-HTML6405-n8000.zip.sha256)
- [Changes since the December 2 build](CHANGELOG.md) · [Previous release](https://github.com/html6405/android_device_samsung_n8000/releases/tag/lineage-21.0-20261202) · [All releases](https://github.com/html6405/android_device_samsung_n8000/releases)
- [Shared N80xx model overview](https://github.com/html6405/android_device_samsung_n80xx-common/tree/lineage-21.0-2026)

`21.0-20261225-HTML6405-n8000.zip` (620,973,244 bytes) · `eng.html64.20261225.110716`

```text
95973ac29b853c9f75cf25411a829c0c69e15a88a1dc47e33c6ad5ac927b90e8
```

This is an experimental release. The security patch level is **August 5, 2024**. The tablet booted with SELinux Enforcing. Some legacy services still use permissive domains. Back up your data before installing.

## What we tested on this build

- Updated an existing December 2 installation through TWRP without wiping data. The ZIP signature, archive integrity and installed kernel matched the release checks. Recovery was unchanged.
- With a SIM inserted, the tester confirmed a cold boot, mobile data and call audio on the tablet, a Bluetooth headset and an analog dock.
- In a separate run without a SIM, Wi-Fi was connected after a short screen-off and wake cycle. Core services stayed up for over 2½ hours with no crash-buffer entries or logged MMC errors in the checks.
- The kernel log confirmed that packed eMMC commands were disabled on this boot. A 2 MiB write, sync and readback on internal storage passed. About 1 GiB of zRAM swap was active. This does not test an external microSD card or establish long-term storage reliability.

We skipped the unplugged deep-sleep test with a SIM. Network recovery after prolonged sleep, SMS on this build, GPS fix, camera recording, S Pen and physical keyboard wake still need checks. The short screen-off test cannot rule out the earlier SurfaceFlinger resume crash. Intermittent green Prime Video previews also remain an open issue. See the [earlier test record](#november-21-2026-experimental-build) for context.

## Required partition layout and installation

The tested 16 GB tablet has **2 GiB SYSTEM**, **500 MiB HIDDEN/VENDOR**, **152 MiB CACHE** and **8 MiB each for BOOT and RECOVERY**. The December 25 package contains a 1,400 MiB SYSTEM image and a 500 MiB vendor image. It writes SYSTEM, HIDDEN and BOOT without repartitioning. We did not establish a minimum layout for all variants.

Before updating, verify the model, partition sizes and ZIP checksum. Keep independent backups of personal files, EFS and the original PARAM image. For an existing compatible LineageOS 21 installation, use a GT-N8000 recovery to install the ZIP and reboot. The no-wipe test used TWRP 3.7.0. Migration from stock, clean installation, Google apps, microG and automatic update delivery were not validated in this run.

## November 21, 2026 experimental build

[Historical release and assets](https://github.com/html6405/android_device_samsung_n8000/releases/tag/lineage-21.0-20261121). The following results apply only to that earlier build and its development candidates. See the [changelog](CHANGELOG.md) for the original ZIP and checksum.

Evidence below distinguishes the earlier 2026-11-21 integration tests from the published LOS21 build with fresh metadata and HEVC advertisement disabled. It does not describe the LOS23.2 release or other models.

| Feature | November 21 evidence |
| --- | --- |
| Boot / graphics | Final candidate boots with kernel build #11 and reaches Android. The SurfaceFlinger `app`-thread SIGSEGV reproduced after longer standby/resume on the earlier candidate remains unresolved; no repair is claimed. |
| DT2W | A missing secure setting defaults to enabled after reboot. Setting changes reach the kernel, and a double-tap event was observed. |
| AVC / Prime previews | Matching cropped AVC probe improves from 94/96 to 96/96 frames; release-build 96-frame and five seek/flush checks pass. Prime was exercised, but intermittent green preview lines reappeared even with HEVC hidden. That issue is not fixed, and HEVC causality is not established. General DRM/player compatibility remains unvalidated. |
| HEVC | **Intentionally not advertised in the released build** through OMX/C2 declarations; runtime registry reports zero HEVC decoders. HEVC-only platform playback is unsupported in this package. Earlier software-OMX tests showed functional 480p/720p and only about 18–22 fps at 1080p; those historical results do not mean HEVC is enabled in the final ROM. Hiding capabilities is a workaround, not a decoder repair or a proven cure for the green previews. |
| Bluetooth / call audio | AIF2-Slave restoration and post-SCO speaker-level fixes are built and installed. Repeated real two-way headset calls and post-call audio still require LOS21 testing. WBS/CVSD stack adaptation is not in this build. |
| RIL / mobile data | RIL starts in its intended SELinux domain. Voice, SMS and data operation are not functionally validated by this test cycle. |
| GPS / Wi-Fi | Services and scoped labels/rules were checked; the old reported denials did not recur in the short captures. Outdoor GPS acquisition, broader Wi-Fi behavior and hotspot need separate tests. |
| S Pen / keyboard / docks | S-Pen gesture node has the intended label. The PID-based `sec_keyboard_kill` workaround is retained and the daemon restarts after wake. Full pen behavior, physical dock/Space-key wake and analog-dock routes remain unverified. |
| Camera | Existing HAL1/OpenCamera path retained. Camera3 port is deferred; no complete camera-recording/playback validation in this cycle. |
| Recovery / updates | Final no-wipe recovery installation and all eight installed component checksums passed; recovery bytes remained unchanged. Fresh OTA timestamp/incremental were verified. Automatic feed delivery remains unvalidated. |

A diagnostic-only temporary re-exposure of the software HEVC decoder on the November 21 build completed eleven bounded clear-content runs. Its 1080p GLES throughput remained about 19.6–21.4 fps against 25–30 fps sources; fresh 720p GPU starts varied from about 27–43 fps, so consistently smooth 720p is not established either. The original HEVC-hiding XML was restored afterward and the registry again offered zero HEVC decoders. These tests do not establish pixel correctness or DRM compatibility, explain the green previews, or mean that the packaged ROM advertises HEVC.

The later sleep test demonstrated real system `mem` suspend and resume, with repeated intervening wakeups; it was not one continuous multihour sleep. A libc-free NEON-register probe reported no mismatch during the observed interval, then was stopped for the planned flash before completing its 12-hour active-time run. It is no longer a running test or a completed 12-hour pass. These observations do not establish a fix for the earlier SurfaceFlinger crash. A separate first-boot kernel allocator panic around ADB reconnection, Bluetooth background-cgroup `EINVAL`, and the reapplication of `/data/data` label categories remain open findings.

SELinux remained **Enforcing** during these LOS21 tests. Existing legacy exceptions and `SELINUX_IGNORE_NEVERALLOWS` remain, so this is not a claim of complete policy/security validation. A durable ARM GETREGS fallback now permits useful native crash traces on the old kernel. Full functional, long-term and clean-data acceptance is still pending. Google-apps/microG combinations are not covered by the recorded tests.

## Sources and building

The shared source branches below track LineageOS 21 development. For an exact snapshot, use the revisions linked in the corresponding release. Proprietary vendor files are required separately.

The November 21 release assets retain the original manifest, revision list and source supplement. A device-tree tag archive alone does not contain the complete Android source tree.

- [n80xx-common LOS21](https://github.com/html6405/android_device_samsung_n80xx-common/tree/lineage-21.0-2026)
- [smdk4412-common LOS21](https://github.com/html6405/android_device_samsung_smdk4412-common/tree/lineage-21.0-2026)
- [Exynos4 kernel LOS21](https://github.com/html6405/android_kernel_samsung_smdk4412/tree/lineage-21.0-2026)

With the matching local Android 14 build tree and dependencies in place:

```sh
source build/envsetup.sh
lunch lineage_n8000-ap2a-userdebug
m -j8 bacon
```

Builds sharing one output tree must be serialized; normal configuration regeneration is required for release metadata and new build definitions. Please report the exact model/build, reproduction steps and sanitized logs. Keep EFS backups, IMEI/IMSI and personal location data private.

## Original device-tree notice

The original `README` is retained unchanged. Its text is preserved here:

Device configuration for the Samsung Galaxy Note 10.1 (3G)

p4noterf a.k.a. GT-N8000

Copyright (C) 2012 The CyanogenMod Project

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
