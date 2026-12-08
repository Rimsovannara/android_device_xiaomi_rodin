# Android Device Tree for Xiaomi Redmi Turbo 4 / POCO X7 Pro (`rodin`)

[![SoC](https://img.shields.io/badge/SoC-Dimensity%208400--Ultra%20(MT6899)-0078D4?style=for-the-badge)](docs/HARDWARE_AUDIT.md)
[![Architecture](https://img.shields.io/badge/ABI-arm64--v8a%20(64--bit%20only)-3DDC84?style=for-the-badge)](#hardware-specifications)
[![Vendor API](https://img.shields.io/badge/Vendor%20API-202404%20(Android%2015)-orange?style=for-the-badge)](#hardware-specifications)
[![Tree Type](https://img.shields.io/badge/Scope-Device%20Tree%20Only%20(No%20Untested%20Builds)-informational?style=for-the-badge)](#status--transparency)

Comprehensive, hardware-verified Android device tree for **Xiaomi Redmi Turbo 4 (`24129RT7CC`)** and its Global/India sibling **POCO X7 Pro (`2412DPC0AG` / `2412DPC0AI`)**, codename **`rodin`**.

Built **100% read-only** from a live rooted Redmi Turbo 4 (`OS4.0.4.0.XOJCNXM` / Vendor `AP3A.240905.015.A2` / `OS4.0.3.1.XOJCN`), designed so **LineageOS / AOSP ROM developers**, **TWRP / OrangeFox / Lineage Recovery maintainers**, and **OEM ROM porters** have every real offset, partition size, VINTF manifest, hardware config, RRO overlay, and proprietary file list in one clean repository.

---

## Status & Transparency

- **Device Tree Only:** No prebuilt ROM or recovery ZIPs are published in this repository. The source device used for read-only extraction has a **locked bootloader**, so no compiled builds have been flashed or boot-tested on hardware yet.
- **Zero Fabricated Data:** Every single partition byte size, `boot`/`init_boot`/`vendor_boot` v4 header address, `super` `lpdump` limit, display cutout SVG path, 129-point brightness curve, UDFPS coordinate, thermal zone, VINTF HAL, kernel module, and `proprietary-files.txt` entry (`5,321` clean 64-bit-only, collision-free paths) was pulled directly from live hardware.

---

## Hardware Specifications

| Component | Verified Specification (`rodin` / `24129RT7CC`) |
| :--- | :--- |
| **SoC** | MediaTek Dimensity 8400-Ultra (`MT6899`) |
| **CPU** | 8× ARMv9.2-A **Cortex-A725** (`0xd87`, **64-bit-only `arm64-v8a`**): 4× 2.10 GHz + 3× 3.00 GHz + 1× 3.25 GHz |
| **GPU** | ARM **Mali-G720 MC7** (`mali_kbase_mt6899_r49.ko`, MEOW EGL, Vulkan 1.3, OpenGL ES 3.2) |
| **Memory & Storage** | 12 GiB LPDDR5X · 256 GB UFS 4.0 (Samsung `KLUEG4RHHF-F0G1`, `112b0000.ufshci`) |
| **Display** | `1220 × 2712` AMOLED (`520 dpi`), `120 / 90 / 60 / 30 Hz`, HDR10+ / Dolby Vision, Local HBM, `104 px` corners, `130 px` punch-hole cutout |
| **Touchscreen** | Dual-source Goodix (`goodix_core_rodin.ko`) / FocalTech (`focaltech_touch_rodin.ko`) + `xiaomi_touch_rodin.ko` |
| **Cameras** | Rear: **50 MP Sony IMX882** (OIS `dw9781c/d`) + **8 MP SmartSens SC820CS** (UW) · Front: **20 MP OmniVision OV20B** |
| **Fingerprint** | Goodix Optical UDFPS (`goodix_fod`, AIDL `IFingerprint` v4) — center `(609, 2437)`, radius `105 px` |
| **Audio & Haptics** | Stereo SmartPA (`fs19xx`), Dolby Atmos (`DAX3_3.12.0.8_r1`), AIDL Audio v2, X-axis Linear Motor (`170 Hz`, RichTap 1.0) |
| **Connectivity** | 5G NR / LTE DSDS (Radio AIDL v3 / MIPC), Wi-Fi 6/6E (`wlan_drv_gen4m_6899.ko`, DBS `ap0`/`ap1`), BT LE Audio, Dual-band GNSS, **NXP `SN220T` NFC + eSE**, Consumer IR |
| **Security & TEE** | Xiaomi **MiTEE** (KeyMint 3.0 / Gatekeeper) + **NXP StrongBox** + **Widevine L1** + **GenieZone** AVF |
| **Battery & Charging** | **6550 mAh** Si-C Li-poly (CN / IN; Global POCO X7 Pro: `6000 mAh`), `mt6375-gauge`, PMICs `MT6363` / `MT6368` / `MT6375` |
| **Kernel & Boot** | GKI 2.0 `6.6.118-android15-8` (`4K` pages), Virtual A/B (`super` = `11 GiB`), `boot` / `init_boot` / `vendor_boot` v4, FBE v2, AVB 1.2 |

---

## Repository Structure

```text
android_device_xiaomi_rodin/
├── BoardConfig.mk              # Exact MT6899 64-bit-only, GKI v4, bootconfig, super (11811160064 B), AVB 1.2, VINTF 202404
├── device.mk                   # Soong namespaces, generic_ramdisk, VAB, AIDL Audio v2, overlays, configs, permissions
├── lineage_rodin.mk            # LineageOS product definition + verified stock vendor fingerprint
├── lineage.dependencies        # hardware/mediatek, hardware/xiaomi, device/mediatek/sepolicy_vndr
├── system.prop / vendor.prop / odm.prop  # Verified Display/SF/VSYNC, Mali/MEOW, UDFPS, Dolby, NFC, Haptics, WLAN/BT/5G props
├── proprietary-files.txt       # 5,321 clean, 64-bit-only, collision-free /vendor, /odm, /vendor_dlkm & /system_ext IMS paths
├── extract-files.py            # LineageOS extract-utils v2 Python blob extractor (zero unverified patchelf hooks)
├── setup-makefiles.py          # LineageOS extract-utils v2 Python makefile generator
├── init/                       # C++ libinit_rodin (early-init regional SKU overrides for CN / GL / IN via ro.boot.hwc)
├── configs/
│   ├── audio/                  # All 12 verbatim audio_policy_*, default_volume_tables, audio_effects*, LE Audio XMLs
│   ├── display/                # Verbatim display_id_4627039422300187648.xml
│   ├── media/                  # Verbatim media_codecs*, media_profiles_V1_0 XMLs
│   ├── modules/                # Verbatim 258-module vendor_dlkm.modules.load dependency order
│   ├── nfc/                    # Verbatim NXP SN220T libnfc-{nci,nxp,nxp_RF}.conf
│   ├── power/                  # Verbatim task_profiles.json
│   ├── seccomp/                # Verbatim mediacodec/mediaextractor/mediaswcodec/c2 seccomp policies
│   ├── vintf/                  # Verbatim vendor/odm/system_ext manifests + generated device_framework_matrix.xml (82 HALs)
│   └── wifi/                   # Verbatim wpa_supplicant* / p2p_supplicant_overlay.conf
├── overlay/
│   ├── RodinFrameworkOverlay/  # Exact 1220x2712 cutout, 104px corners, 130px status bar, 129-pt brightness, 6550 mAh power_profile
│   ├── RodinSystemUIOverlay/   # Exact UDFPS (609, 2437, r=105), OLED burn-in & cutout protection
│   ├── RodinSettingsOverlay/   # Smooth display 120 Hz & vibration intensity controls
│   ├── RodinWifiOverlay/       # 5GHz/6GHz/802.11ax + bridged SoftAP concurrency
│   └── RodinLineageOverlay/    # Fast charging & high touch polling
├── recovery/
│   ├── BoardConfig.recovery.mk # Drop-in TWRP / OrangeFox / Lineage Recovery flags (vendor_boot v4, FBE v2, touch modules)
│   ├── twrp.flags              # Verified partition backup/flash definitions
│   └── root/system/etc/recovery.fstab
├── rootdir/                    # Android.bp, clean AOSP fstab.mt6899, stock fstab, all 16 platform/thermal/charging init.*.rc, auto-loaded init.rodin.rc, ueventd.mt6899.rc
├── sepolicy/                   # Device-specific vendor contexts + bringup notes
└── docs/
    ├── HARDWARE_AUDIT.md       # Full live audit: all 98 partitions (bytes), lpdump, boot v4 headers, 66 thermal zones
    └── BRINGUP_GUIDE.md        # Step-by-step guide for ROM, Recovery, and Port developers
```

---

## Quick Start for Developers

- **Full Hardware Reference:** Read [`docs/HARDWARE_AUDIT.md`](docs/HARDWARE_AUDIT.md)
- **ROM / Recovery / Port Instructions:** Read [`docs/BRINGUP_GUIDE.md`](docs/BRINGUP_GUIDE.md)

## License

Device tree configuration files and scripts are licensed under the **Apache License 2.0** (`SPDX-License-Identifier: Apache-2.0`). Verbatim vendor configuration files extracted from Xiaomi/MediaTek firmware remain property of their respective copyright holders.
