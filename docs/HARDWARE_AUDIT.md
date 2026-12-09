# Live Hardware & Firmware Audit — Xiaomi Redmi Turbo 4 (`rodin` / `MT6899`)

> **Extraction Method:** 100% **read-only** live inspection on a rooted **Redmi Turbo 4 (`24129RT7CC`)** running stock **HyperOS 4 (`OS4.0.4.0.XOJCNXM`, Android 17 SDK 37)** atop its stock **Android 15 (`AP3A.240905.015.A2` / `OS4.0.3.1.XOJCN`, Vendor API `202404`)** vendor.
> Every value in this audit is measured directly from `/proc`, `/sys`, `blockdev`, `lpdump`, `dumpsys`, `getprop`, `/vendor`, `/odm`, `/vendor_dlkm`, and raw `boot`/`init_boot`/`vendor_boot` v4 headers.

---

## 1. Platform & Identity

| Field | Verified Live Value |
| :--- | :--- |
| **Brand / Manufacturer** | `Redmi` / `Xiaomi` |
| **Codename / Board / SKU** | `rodin` (`ro.boot.product.hardware.sku=rodin`, `ro.boot.hwversion=1.9.0`) |
| **Market Name (CN / GL / IN)** | `REDMI Turbo 4` (`24129RT7CC` CN) · Global/India sibling: `POCO X7 Pro` (`2412DPC0AG` / `2412DPC0AI`) |
| **SoC / Platform** | **MediaTek Dimensity 8400-Ultra (`MT6899`)**, DT: `mediatek,MT6899` |
| **CPU Architecture** | **Pure 64-bit-only ARMv9.2-A (`arm64-v8a` only, `ro.zygote=zygote64`)** — 8× ARM **Cortex-A725** (`CPU part: 0xd87`, `sve2`, `bf16`, `i8mm`, `paca`, `pacg`, `bti`) |
| **CPU Clusters (Verified `/sys/.../cpufreq`)** | Cluster 0 (`cpu0-3`): `300 – 2100 MHz` · Cluster 1 (`cpu4-6`): `400 – 3000 MHz` · Cluster 2 (`cpu7`): `1000 – 3250 MHz` |
| **32-bit Compatibility** | Hardware has **no AArch32 EL0**; stock uses MediaTek **HBT** binary translator (`hbt.ko`, `ro.vendor.mtk.hbt_binfmt_misc_support=1`) |
| **GPU** | **ARM Mali-G720 MC7** (`mali_kbase_mt6899_r49.ko`, `ro.hardware.vulkan=mali`, `ro.hardware.egl=meow`, OpenGL ES 3.2, Vulkan 1.3) |
| **RAM** | **12 GiB LPDDR5X** (`androidboot.ddr_size=12884901888`, `MemTotal=11,583,772 kB`, ZRAM 100%) |
| **Storage** | **256 GB UFS 4.0** — **Samsung `KLUEG4RHHF-F0G1`** (`rev 1200`, controller `112b0000.ufshci`, driver `ufs_mediatek_mod`) |
| **Kernel** | `6.6.118-android15-8-gf72a02f47f4b-abogki551678766-4k` (GKI 2.0 Android 15 6.6 LTS, **4 KiB pages**) |
| **Vendor / Board API Level** | `ro.product.first_api_level=35`, `ro.board.api_level=202404`, `ro.vendor.build.security_patch=2026-09-01` |
| **Hypervisor / AVF** | MediaTek **GenieZone** (`ro.boot.hypervisor.version=GenieZone`, `ro.boot.hypervisor.vm.supported=1`) |
| **Encryption & AVB** | **FBE v2** (`aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized`, metadata key at `/metadata/vold/metadata_encryption`, `fsverity`), **AVB 1.2** (`sha256`) |

---

## 2. Display, Cutout, Brightness & Touch

| Parameter | Verified Live Value |
| :--- | :--- |
| **Panel Driver (cmdline / sysfs)** | `dsi_o10_42_02_0a_dsc_vdo` (`panel-o10-42-02-0a-dsc-vdo`, AMOLED DSC video mode, Local HBM, `/sys/class/leds/lcd-backlight/max_brightness=16383` 14-bit) |
| **Resolution & Density** | `1220 × 2712` px · `520 dpi` (`density=3.25`, `xDpi/yDpi=445.61404`) |
| **Refresh Rates** | `[120.0, 90.0, 60.0, 30.0]` Hz (default mode `id=3` = `120 Hz`, HWC AIDL `3.3`) |
| **HDR & Color Modes** | HDR types `[1, 2, 3, 4]` (**Dolby Vision, HDR10, HLG, HDR10+**), Color modes `[0, 7, 9]`, P3 WCG |
| **Backlight Adapter** | `SurfaceControl` (`useSurfaceControl=true`), `mNits=[2.0, 500.0, 1400.0, 1401.0]`, `mBacklight=[0.000854597, 0.499938, 0.99993896, 1.0]`, `default=0.07496032` |
| **Auto-Brightness Curve** | Exact **129-point** lux (`0 – 100,000`) to nits (`3.5 – 1400.0`) curve embedded in `overlay/RodinFrameworkOverlay/res/values/config.xml` |
| **Display Cutout** | SVG Path: `M 0,0 H -33 V 130 H 33 V 0 H 0 Z` · Bounding Rect: `(577, 0 - 643, 130)` · Status Bar Height: `130 px` (`40 dp`) |
| **Rounded Corners** | Top/Bottom Left/Right radius = **`104 px`** (`32 dp`) |
| **Touchscreen Modules** | `xiaomi_touch_rodin.ko` + dual-source **`goodix_core_rodin.ko`** (active `goodix_ts` on tested unit) & **`focaltech_touch_rodin.ko`** |

---

## 3. Cameras, Biometrics, Sensors, Audio, Connectivity & Power

| Subsystem | Verified Live Hardware & Drivers |
| :--- | :--- |
| **Rear Main Camera** | **Sony IMX882 / LYT-600** (50 MP, OIS `dw9781c.ko` / `dw9781d.ko`, MTK ISP8 `mtk-cam-isp8.ko`) |
| **Rear Ultra-Wide** | **SmartSens SC820CS** (8 MP) |
| **Front Selfie Camera** | **OmniVision OV20B** (20 MP) |
| **LED Flash** | `ocp81377.ko` / `lm3644.ko` + `flashlight.ko` |
| **Fingerprint (UDFPS)** | **Goodix Optical Under-Display** (`goodix_fod`, module `ofilm`, AIDL `IFingerprint` v4 `AHBF-V4`), top-left `(504, 2332)`, size `210×210`, **center `(609, 2437)`, radius `105 px`** |
| **Audio & Speakers** | MT6899 AFE + MT6368 codec + Stereo SmartPA (`fs19xx`, kernel `snd-soc-aw882xx`/`rt5512`/`tfa98xx`) + **Dolby Atmos (`DAX3_3.12.0.8_r1`)** + **AIDL Audio Core v2 / Effect v2** + USB offload |
| **Haptics / Vibrator** | Linear X-axis motor (`170 Hz` f0, RichTap 1.0): triple-source drivers `haptic.ko`, `si_haptic.ko` (`0-006b`), `aac_haptic.ko` (`0-005f`), Awinic (`0-005a`) |
| **Sensors (42 HW sensors)** | **ST `lsm6dsvq`** (400 Hz acc/gyro), **QST `qmc6308`** (mag), **AMS `tsl2522`** (ALS), **Elliptic Ultrasound** virtual proximity (`elliptic-ultrasound.ko`, `mtk-scp-ultra.ko`), SCP SensorHub + ContextHub v3 |
| **NFC & Secure Element** | **NXP `SN220T`** (`nxp_i2c.ko`, `p73.ko`), `eSE + HCE + HCE-F + UICC`, NXP StrongBox KeyMint & Weaver |
| **TEE / Security** | **Xiaomi MiTEE** (KeyMint 3.0, Gatekeeper, Identity 5.0, SecureClock, SharedSecret) + **NXP StrongBox** + **Widevine L1** (`widevine_driver.ko`, `ro.netflix.bsp_rev=MT6899-39863-1`) |
| **Wi-Fi / BT / GNSS / IR** | MediaTek **Gen4m MT6899 / CONNAC2x** (`wlan_drv_gen4m_6899.ko`, DBS `ap0`/`ap1`), `bt_drv_6899.ko` (A2DP + LE Audio offload `ums-cg`), `gps_drv_dl_v051.ko` + `gps_scp.ko`, Consumer IR (`mtk_irtx_pwm.ko`) |
| **Modem / Telephony** | 5G NR / LTE / WCDMA / GSM DSDS (`N/Lf/Lt/W/G`, MediaTek Fusion RIL / MIPC, Radio AIDL v3, VoLTE / VoWiFi / ViLTE, AP-assisted IWLAN) |
| **Battery & PMIC** | **6550 mAh** Si-C Li-poly (`charge_full_design=6550000` uAh, `voltage_max=4585 mV` on CN Redmi Turbo 4), fuel gauge `mt6375-gauge`, PMICs **MT6363 + MT6368 + MT6375** |

---

## 4. GKI 2.0 Boot Image Headers (Binary-Parsed from `*_a`)

| Image | Header Ver | Header Size | Page Size | Kernel / Ramdisk / DTB Sizes | Exact Load Addresses & Notes |
| :--- | :---: | :---: | :---: | :--- | :--- |
| **`boot_a`** | `4` | `1584` B | `4096` B | `kernel=17,299,611` B · `ramdisk=0` B | Pure GKI 2.0 kernel image (`Image.lz4`, LZ4 legacy magic `02 21 4c 18`) |
| **`init_boot_a`** | `4` | `1584` B | `4096` B | `kernel=0` B · `ramdisk=3,132,681` B | Generic first-stage Android ramdisk (LZ4 legacy magic `02 21 4c 18`) |
| **`vendor_boot_a`** | `4` | `2128` B | `4096` B | `vendor_ramdisk=43,397,137` B · `dtb=444,841` B | `kernel=0x40000000`, `ramdisk=0x66f00000`, `tags=0x47c80000`, `dtb=0x47c80000`; LZ4 legacy ramdisk (`02 21 4c 18`), v4 table has **2 entries** (platform + recovery, `216` B); cmdline: `bootopt=64S3,32N2,64N2 erofs.reserved_pages=64` |

---

## 5. `super` Dynamic Partition Layout (`lpdump`)

- **Metadata version:** `10.2` · **Header flags:** `virtual_ab_device` · **XOR compression:** enabled (`1`)
- **Total `super` size:** **`11,811,160,064` bytes** (`11,264.00 MiB` / `11.00 GiB`)
- **Dynamic Group `main_a` / `main_b` Max Size:** **`11,800,674,304` bytes** (`11,254.00 MiB`)
- **Stock Logical Partitions inside `super`:** `system`, `system_ext`, `product`, `vendor`, `odm`, `system_dlkm`, `vendor_dlkm`, `odm_dlkm`, plus HyperOS-specific `mi_ext` and `mi_product`.

---

## 6. Complete Physical Partition Table (`98` Entries Verified via `blockdev --getsize64`)

| Partition Name | Exact Size (Bytes) | Size (MiB) |
| :--- | ---: | ---: |
| `apusys_a` | `4,194,304` | `4.00 MiB` |
| `apusys_b` | `4,194,304` | `4.00 MiB` |
| `audio_dsp_a` | `25,165,824` | `24.00 MiB` |
| `audio_dsp_b` | `25,165,824` | `24.00 MiB` |
| `blackbox` | `171,966,464` | `164.00 MiB` |
| `boot_a` | `67,108,864` | `64.00 MiB` |
| `boot_b` | `67,108,864` | `64.00 MiB` |
| `boot_para` | `1,048,576` | `1.00 MiB` |
| `ccu_a` | `4,194,304` | `4.00 MiB` |
| `ccu_b` | `4,194,304` | `4.00 MiB` |
| `charger` | `1,048,576` | `1.00 MiB` |
| `connsys_bt_a` | `8,388,608` | `8.00 MiB` |
| `connsys_bt_b` | `8,388,608` | `8.00 MiB` |
| `connsys_gnss_a` | `8,388,608` | `8.00 MiB` |
| `connsys_gnss_b` | `8,388,608` | `8.00 MiB` |
| `connsys_wifi_a` | `8,388,608` | `8.00 MiB` |
| `connsys_wifi_b` | `8,388,608` | `8.00 MiB` |
| `countrycode_a` | `1,048,576` | `1.00 MiB` |
| `countrycode_b` | `1,048,576` | `1.00 MiB` |
| `dpm_a` | `4,194,304` | `4.00 MiB` |
| `dpm_b` | `4,194,304` | `4.00 MiB` |
| `dram_para` | `26,738,688` | `25.50 MiB` |
| `dtbo_a` | `8,388,608` | `8.00 MiB` |
| `dtbo_b` | `8,388,608` | `8.00 MiB` |
| `efuse` | `524,288` | `0.50 MiB` |
| `expdb` | `134,217,728` | `128.00 MiB` |
| `ffu` | `8,388,608` | `8.00 MiB` |
| `flashinfo` | `16,777,216` | `16.00 MiB` |
| `frp` | `1,048,576` | `1.00 MiB` |
| `gpueb_a` | `2,097,152` | `2.00 MiB` |
| `gpueb_b` | `2,097,152` | `2.00 MiB` |
| `gsort` | `22,020,096` | `21.00 MiB` |
| `gz_a` | `33,554,432` | `32.00 MiB` |
| `gz_b` | `33,554,432` | `32.00 MiB` |
| `init_boot_a` | `8,388,608` | `8.00 MiB` |
| `init_boot_b` | `8,388,608` | `8.00 MiB` |
| `lk_a` | `16,777,216` | `16.00 MiB` |
| `lk_b` | `16,777,216` | `16.00 MiB` |
| `logo_a` | `55,574,528` | `53.00 MiB` |
| `logo_b` | `50,331,648` | `48.00 MiB` |
| `mcf_ota_a` | `33,554,432` | `32.00 MiB` |
| `mcf_ota_b` | `33,554,432` | `32.00 MiB` |
| `mcupm_a` | `2,097,152` | `2.00 MiB` |
| `mcupm_b` | `2,097,152` | `2.00 MiB` |
| `md_sec` | `8,388,608` | `8.00 MiB` |
| `mem` | `4,194,304` | `4.00 MiB` |
| `metadata` | `73,891,840` | `70.47 MiB` |
| `misc` | `4,194,304` | `4.00 MiB` |
| `modem_a` | `209,715,200` | `200.00 MiB` |
| `modem_b` | `209,715,200` | `200.00 MiB` |
| `mvpu_algo_a` | `67,108,864` | `64.00 MiB` |
| `mvpu_algo_b` | `67,108,864` | `64.00 MiB` |
| `nvcfg` | `33,554,432` | `32.00 MiB` |
| `nvdata` | `83,886,080` | `80.00 MiB` |
| `nvram` | `67,108,864` | `64.00 MiB` |
| `oops` | `16,777,216` | `16.00 MiB` |
| `otp` | `45,088,768` | `43.00 MiB` |
| `para` | `524,288` | `0.50 MiB` |
| `persist` | `50,331,648` | `48.00 MiB` |
| `pi_img_a` | `2,097,152` | `2.00 MiB` |
| `pi_img_b` | `2,097,152` | `2.00 MiB` |
| `preloader_raw_a` | `8,384,512` | `8.00 MiB` |
| `preloader_raw_b` | `8,384,512` | `8.00 MiB` |
| `proinfo` | `3,145,728` | `3.00 MiB` |
| `protect1` | `16,777,216` | `16.00 MiB` |
| `protect2` | `16,777,216` | `16.00 MiB` |
| `pstore` | `139,460,608` | `133.00 MiB` |
| `pvmfw_a` | `2,097,152` | `2.00 MiB` |
| `pvmfw_b` | `2,097,152` | `2.00 MiB` |
| `rescue` | `134,217,728` | `128.00 MiB` |
| `rotfw_a` | `8,388,608` | `8.00 MiB` |
| `rotfw_b` | `8,388,608` | `8.00 MiB` |
| `scp_a` | `16,777,216` | `16.00 MiB` |
| `scp_b` | `16,777,216` | `16.00 MiB` |
| `sda` | `8,388,608` | `8.00 MiB` |
| `sdb` | `8,388,608` | `8.00 MiB` |
| `sdc` | `255,894,487,040` | `244,040.00 MiB` |
| `sec1` | `2,097,152` | `2.00 MiB` |
| `seccfg` | `8,388,608` | `8.00 MiB` |
| `spmfw_a` | `1,048,576` | `1.00 MiB` |
| `spmfw_b` | `1,048,576` | `1.00 MiB` |
| `sspm_a` | `2,097,152` | `2.00 MiB` |
| `sspm_b` | `2,097,152` | `2.00 MiB` |
| `super` | `11,811,160,064` | `11,264.00 MiB` |
| `tee_a` | `6,291,456` | `6.00 MiB` |
| `tee_b` | `6,291,456` | `6.00 MiB` |
| `userdata` | `241,580,343,296` | `230,388.97 MiB` |
| `vb` | `4,194,304` | `4.00 MiB` |
| `vbmeta_a` | `8,388,608` | `8.00 MiB` |
| `vbmeta_b` | `8,388,608` | `8.00 MiB` |
| `vbmeta_system_a` | `8,388,608` | `8.00 MiB` |
| `vbmeta_system_b` | `8,388,608` | `8.00 MiB` |
| `vbmeta_vendor_a` | `8,388,608` | `8.00 MiB` |
| `vbmeta_vendor_b` | `8,388,608` | `8.00 MiB` |
| `vcp_a` | `6,291,456` | `6.00 MiB` |
| `vcp_b` | `6,291,456` | `6.00 MiB` |
| `vendor_boot_a` | `67,108,864` | `64.00 MiB` |
| `vendor_boot_b` | `67,108,864` | `64.00 MiB` |

---

## 7. Thermal Zones (`66` Verified `/sys/class/thermal/thermal_zone*`)

`thermal_zone0` (`bms`), `thermal_zone2` (`mtk-slave-charger`), `thermal_zone3` (`mtk-mst-div-chg`), `thermal_zone4` (`mtk-slv-div-chg`), `thermal_zone5` (`mtk-mst-hvdiv-chg`), `thermal_zone6` (`mtk-slv-hvdiv-chg`), `thermal_zone7` (`mt6375-gauge`), `thermal_zone8` (`battery`), `thermal_zone9` (`soc_max`), `thermal_zone10` (`cpu-little-core0`), `thermal_zone11` (`cpu-little-core1`), `thermal_zone12` (`cpu-little-core2`), `thermal_zone13` (`cpu-little-core3`), `thermal_zone14` (`cpu-medium-core4-0`), `thermal_zone15` (`cpu-medium-core4-1`), `thermal_zone16` (`cpu-medium-core5-0`), `thermal_zone17` (`cpu-medium-core5-1`), `thermal_zone18` (`cpu-medium-core6-0`), `thermal_zone19` (`cpu-medium-core6-1`), `thermal_zone1` (`mtk-master-charger`), `thermal_zone20` (`cpu-big-core7-0`), `thermal_zone21` (`cpu-big-core7-1`), `thermal_zone22` (`cpu-dsu0`), `thermal_zone23` (`cpu-dsu1`), `thermal_zone24` (`cpu-dsu2`), `thermal_zone25` (`cpu-dsu3`), `thermal_zone26` (`soc-top0`), `thermal_zone27` (`soc-top1`), `thermal_zone28` (`soc-top2`), `thermal_zone29` (`soc-top3`), `thermal_zone30` (`soc-bot0`), `thermal_zone31` (`soc-bot1`), `thermal_zone32` (`soc-bot2`), `thermal_zone33` (`soc-bot3`), `thermal_zone34` (`apu-a0`), `thermal_zone35` (`gpu0`), `thermal_zone36` (`gpu1`), `thermal_zone37` (`gpu2`), `thermal_zone38` (`pmic6363-vio18`), `thermal_zone39` (`pmic6363-vs1-vs3`), `thermal_zone40` (`pmic6363-bk3-bk7`), `thermal_zone41` (`pmic6363-vs2`), `thermal_zone42` (`pmic6368-buck1`), `thermal_zone43` (`pmic6368-vpa`), `thermal_zone44` (`pmic6368-vcn33-1`), `thermal_zone45` (`pmic6368-vrf18-aif`), `thermal_zone46` (`quiet_therm`), `thermal_zone47` (`wifi_therm`), `thermal_zone48` (`flash_therm`), `thermal_zone49` (`charger1_therm`), `thermal_zone50` (`ScreenPmic_therm`), `thermal_zone51` (`mtktsAP`), `thermal_zone52` (`mtktsbtsmdpa`), `thermal_zone53` (`mtktsbtsnrpa`), `thermal_zone54` (`vtskin-max`), `thermal_zone55` (`vtskin1`), `thermal_zone56` (`vtskin2`), `thermal_zone57` (`vtskin3`), `thermal_zone58` (`vtskin4`), `thermal_zone59` (`vtskin5`), `thermal_zone60` (`vtskin6`), `thermal_zone61` (`vtskin7`), `thermal_zone62` (`vtskin8`), `thermal_zone63` (`vtskin9`), `thermal_zone64` (`vtskin10`), `thermal_zone65` (`consys`)

---

## 8. Kernel Modules (`vendor_dlkm`)

All **258** load-ordered modules from `/vendor_dlkm/lib/modules/modules.load` are archived verbatim in [`configs/modules/vendor_dlkm.modules.load`](../configs/modules/vendor_dlkm.modules.load). Key recovery-critical modules:
- **Touchscreen:** `xiaomi_touch_rodin.ko`, `goodix_core_rodin.ko`, `focaltech_touch_rodin.ko`
- **Haptics:** `haptic.ko`, `si_haptic.ko`, `aac_haptic.ko`
- **Display/GPU:** `mali_prot_alloc_mt6899_r49.ko`, `mali_mgm_mt6899_r49.ko`, `mali_kbase_mt6899_r49.ko`, `ged.ko`
- **Wi-Fi / BT / NFC:** `conninfra.ko`, `wmt_chrdev_wifi_connac2.ko`, `wlan_drv_gen4m_6899.ko`, `bt_drv_6899.ko`, `nxp_i2c.ko`, `p73.ko`
