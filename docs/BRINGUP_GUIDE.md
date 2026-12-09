# Developer Bringup Guide — Xiaomi Redmi Turbo 4 / POCO X7 Pro (`rodin` / `MT6899`)

> **Important Status Notice:**
> This device tree was extracted **100% read-only** from a live rooted **Redmi Turbo 4 (`24129RT7CC`)** whose **bootloader is locked**.
> Every hardware address, partition size, VINTF manifest, config file, overlay constant, and proprietary blob path in this repository is **100% real and verified on-device**, but **full ROM/recovery builds have NOT been flashed or boot-tested yet**. Use this tree as an accurate, zero-guesswork engineering foundation on an **unlocked** `rodin` unit.

---

## 1. Using This Tree for LineageOS / AOSP Custom ROMs

### Step 1: Clone Required Repositories
```bash
# Device tree
git clone https://github.com/Rimsovannara/android_device_xiaomi_rodin device/xiaomi/rodin

# MediaTek & Xiaomi common dependencies (match your ROM branch, e.g., lineage-22.2 / lineage-23.0)
git clone https://github.com/LineageOS/android_hardware_mediatek hardware/mediatek
git clone https://github.com/LineageOS/android_hardware_xiaomi hardware/xiaomi
git clone https://github.com/LineageOS/android_device_mediatek_sepolicy_vndr device/mediatek/sepolicy_vndr
```

### Step 2: Extract Prebuilt Kernel, DTB, DTBO, and Proprietary Blobs
From a stock `rodin` firmware package (`OS4.0.4.0.XOJCNXM` or matching Android 15 vendor `OS2.0.x` / `OS4.0.x`):
1. Unpack `payload.bin` (with `payload-dumper-go`) to obtain `boot.img`, `init_boot.img`, `vendor_boot.img`, `dtbo.img`, `vendor.img`, `odm.img`, `vendor_dlkm.img`, `odm_dlkm.img`.
2. Unpack `boot.img` and `vendor_boot.img` (with `unpack_bootimg`) to extract `Image.lz4` (LZ4-legacy compressed GKI kernel), `dtb.img`, and `vendor_boot` ramdisk kernel modules into `device/xiaomi/rodin-kernel/`.
3. Uncomment the prebuilt kernel lines in `BoardConfig.mk` (`TARGET_PREBUILT_KERNEL`, `TARGET_PREBUILT_DTB`, `BOARD_PREBUILT_DTBOIMAGE`).
4. Run the proprietary extractor:
```bash
cd device/xiaomi/rodin
./extract-files.py /path/to/unpacked_stock_dump
```

### Step 3: Build
```bash
source build/envsetup.sh
lunch lineage_rodin-userdebug
mka bacon
```

### Known Bringup Checklist (for First Unlocked Test Unit)
1. **Pure 64-bit-only (`arm64-v8a`):** `MT6899` (`8× Cortex-A725`) has **no AArch32 EL0**. Keep `core_64_bit_only.mk` and `ro.zygote=zygote64`. Never add `TARGET_2ND_ARCH`.
2. **SELinux Bringup:** Start initial boot with `androidboot.selinux=permissive` to collect `audit2allow` denials for Xiaomi-specific `mitee`, `goodix_fod`, `touchfeature`, and `displayfeature` services, then lock down `sepolicy/vendor/` and switch back to `enforcing`.
3. **Optical UDFPS (Goodix `AHBF-V4`):** Exact sensor center is `(609, 2437)` radius `105 px` (`504,2332` / `210×210`). Wire `hardware/xiaomi` AIDL UDFPS HBM / Local HBM (`ro.vendor.localhbm.enable=true`) to Xiaomi's `displayfeature` / `touchfeature` nodes.
4. **IMS / VoLTE / 5G NR:** MediaTek `alps-mp-v0.mp1.tc8sp2` uses AIDL Radio v3 + MIPC (`c6m_1rild`). Verify `ims` / `mtkradioex` system_ext APKs if carrier VoLTE/VoWiFi requires MediaTek's IMS service.
5. **Regional Variants (`CN` / `GL` / `IN`):**
   - China (`ro.boot.hwc=CN`): **Redmi Turbo 4** (`24129RT7CC`, `6550 mAh`)
   - Global (`ro.boot.hwc=GL`): **POCO X7 Pro** (`2412DPC0AG`, `6000 mAh` — adjust `battery.capacity` in `power_profile.xml` if targeting Global)
   - India (`ro.boot.hwc=IN`): **POCO X7 Pro** (`2412DPC0AI`, `6550 mAh`)

---

## 2. Using This Tree for TWRP / OrangeFox / Lineage Recovery

All exact recovery bringup parameters are ready in [`recovery/`](../recovery/):
- [`recovery/BoardConfig.recovery.mk`](../recovery/BoardConfig.recovery.mk): Verified `1220×2712`, `BGRA_8888`, `vendor_boot` v4 dual-ramdisk layout, FBE v2 (`aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized`), USB VID/PID (`18D1`/`D001`/`4EE0`), and exact touchscreen/haptics modules (`xiaomi_touch_rodin.ko`, `goodix_core_rodin.ko`, `focaltech_touch_rodin.ko`, `haptic.ko`, `si_haptic.ko`, `aac_haptic.ko`).
- [`recovery/twrp.flags`](../recovery/twrp.flags): Verified backup/flash partition table for all key partitions (`boot`, `init_boot`, `vendor_boot`, `dtbo`, `vbmeta*`, `metadata`, `userdata`, `persist`, `nvram`, `nvdata`, `protect1/2`).
- [`recovery/root/system/etc/recovery.fstab`](../recovery/root/system/etc/recovery.fstab): Verified logical + physical mount layout.

> **Tip for Recovery Developers:** Because `rodin` ships with Android 15 `vendor_boot` v4 (`entries=2`), pack your custom recovery ramdisk into the **`vendor_boot`** recovery ramdisk entry (or flash via `fastboot flash vendor_boot`), and include the MiTEE + NXP StrongBox keymint/gatekeeper blobs from stock `vendor_boot` ramdisk for FBE v2 `/data` decryption.

---

## 3. Using This Tree for HyperOS / OEM ROM Ports

- Stock `fstab.mt6899` (including Xiaomi's `mi_ext` / `mi_product` overlayfs mounts) is preserved verbatim at [`rootdir/etc/fstab.mt6899.stock`](../rootdir/etc/fstab.mt6899.stock).
- Full `super` logical budget is **`11,800,674,304` bytes** (`~11.00 GiB`) inside `main_a`/`main_b`.
- All **131** live VINTF HALs (`vendor`, `odm`, `system_ext`) and **258** `vendor_dlkm` kernel modules are documented in [`docs/HARDWARE_AUDIT.md`](HARDWARE_AUDIT.md).
