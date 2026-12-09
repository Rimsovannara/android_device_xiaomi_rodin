#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
# BoardConfig for Xiaomi Redmi Turbo 4 / POCO X7 Pro (rodin)
# SoC: MediaTek Dimensity 8400-Ultra (MT6899, 8x ARM Cortex-A725, Mali-G720 MC7)
#
# All partition sizes, boot header addresses, VINTF levels, and hardware flags
# below were verified 100% read-only against a live Redmi Turbo 4 (24129RT7CC,
# OS4.0.4.0.XOJCNXM / Vendor AP3A.240905.015.A2 / OS4.0.3.1.XOJCN).
#

DEVICE_PATH := device/xiaomi/rodin

# ==============================================================================
# Architecture (Pure 64-bit-only ARMv9.2-A — 8x Cortex-A725, NO AArch32 EL0)
# ==============================================================================
# Verified from /proc/cpuinfo (CPU part 0xd87 x8) and stock /odm/etc/build.prop:
#   ro.product.cpu.abilist=arm64-v8a, ro.product.cpu.abilist32=
#   ro.zygote=zygote64
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv9-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a55

TARGET_USES_64_BIT_BINDER := true
TARGET_SUPPORTS_64_BIT_APPS := true

# Regional SKU libinit (CN Redmi Turbo 4 / GL & IN POCO X7 Pro)
TARGET_INIT_VENDOR_LIB := //device/xiaomi/rodin:libinit_rodin
TARGET_RECOVERY_DEVICE_MODULES := libinit_rodin

# ==============================================================================
# Platform & Bootloader
# ==============================================================================
TARGET_BOARD_PLATFORM := mt6899
TARGET_BOOTLOADER_BOARD_NAME := rodin
TARGET_NO_BOOTLOADER := true

# Android 15 (202404) Vendor API level
BOARD_SHIPPING_API_LEVEL := 35
BOARD_API_LEVEL := 202404

# ==============================================================================
# Kernel & GKI 2.0 Boot Images (boot v4 + init_boot v4 + vendor_boot v4)
# ==============================================================================
# Live stock kernel: Linux 6.6.118-android15-8-gf72a02f47f4b-abogki551678766-4k
# Parsed directly from raw /dev/block/by-name/{boot,init_boot,vendor_boot}_a:
#   boot_a:        v4, hdr_size=1584, kernel=17,299,611 B, ramdisk=0 B
#   init_boot_a:   v4, hdr_size=1584, kernel=0 B, ramdisk=3,132,681 B
#   vendor_boot_a: v4, hdr_size=2128, page_size=4096, dtb=444,841 B,
#                  ramdisk=43,397,137 B (table: 2 entries — platform + recovery)
#   Load addrs:    kernel=0x40000000, ramdisk=0x66f00000,
#                  tags=0x47c80000, dtb=0x47c80000
BOARD_BOOT_HEADER_VERSION := 4
BOARD_INIT_BOOT_HEADER_VERSION := 4
BOARD_KERNEL_PAGESIZE := 4096
BOARD_KERNEL_BASE := 0x40000000
BOARD_KERNEL_OFFSET := 0x00000000
BOARD_RAMDISK_OFFSET := 0x26f00000
BOARD_KERNEL_TAGS_OFFSET := 0x07c80000
BOARD_DTB_OFFSET := 0x07c80000

BOARD_KERNEL_CMDLINE := bootopt=64S3,32N2,64N2 erofs.reserved_pages=64
BOARD_BOOTCONFIG := \
    androidboot.hardware=mt6899 \
    androidboot.boot_devices=bootdevice,soc/112b0000.ufshci,112b0000.ufshci

BOARD_MKBOOTIMG_ARGS := \
    --header_version $(BOARD_BOOT_HEADER_VERSION) \
    --dtb_offset $(BOARD_DTB_OFFSET) \
    --ramdisk_offset $(BOARD_RAMDISK_OFFSET) \
    --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)

BOARD_MKBOOTIMG_INIT_ARGS := \
    --header_version $(BOARD_INIT_BOOT_HEADER_VERSION)

BOARD_KERNEL_IMAGE_NAME := Image.lz4
BOARD_USES_GENERIC_KERNEL_IMAGE := true
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_RAMDISK_USE_LZ4 := true

# Prebuilt kernel/DTB/DTBO layout (populate from stock firmware extraction)
# Verified live compression magic: boot_a, init_boot_a, vendor_boot_a all use LZ4 legacy (02 21 4c 18)
# TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)-kernel/Image.lz4
# TARGET_PREBUILT_DTB := $(DEVICE_PATH)-kernel/dtb.img
# BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)-kernel/dtbo.img

# Recovery lives inside vendor_boot v4 ramdisk table (entry 2)
BOARD_USES_RECOVERY_AS_BOOT := false
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
BOARD_MOVE_GSI_AVB_KEYS_TO_VENDOR_BOOT := true
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/etc/fstab.mt6899
TARGET_RECOVERY_PIXEL_FORMAT := BGRA_8888
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true

# ==============================================================================
# Partitions (Exact byte sizes verified via blockdev --getsize64 & lpdump)
# ==============================================================================
BOARD_FLASH_BLOCK_SIZE := 262144 # (BOARD_KERNEL_PAGESIZE * 64)

BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_INIT_BOOT_IMAGE_PARTITION_SIZE := 8388608
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_DTBOIMG_PARTITION_SIZE := 8388608

# Virtual A/B & Dynamic Partitions (lpdump: super=11811160064, main=11800674304)
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    boot \
    dtbo \
    init_boot \
    odm \
    odm_dlkm \
    product \
    system \
    system_dlkm \
    system_ext \
    vbmeta \
    vbmeta_system \
    vbmeta_vendor \
    vendor \
    vendor_boot \
    vendor_dlkm

BOARD_USES_METADATA_PARTITION := true
BOARD_SUPER_PARTITION_SIZE := 11811160064
BOARD_SUPER_PARTITION_GROUPS := main
BOARD_MAIN_SIZE := 11800674304
BOARD_MAIN_PARTITION_LIST := \
    odm \
    odm_dlkm \
    product \
    system \
    system_dlkm \
    system_ext \
    vendor \
    vendor_dlkm

# Filesystem types (stock mounts all RO dynamic partitions as EROFS, /data & /metadata as F2FS)
BOARD_EROFS_COMPRESSOR := lz4
BOARD_EROFS_PCLUSTER_SIZE := 262144
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs
BOARD_METADATAIMAGE_FILE_SYSTEM_TYPE := f2fs
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_ODMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_USES_SYSTEM_DLKMIMAGE := true
BOARD_USES_VENDOR_DLKMIMAGE := true
BOARD_USES_ODM_DLKMIMAGE := true
BOARD_SYSTEM_DLKMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_ODM_DLKMIMAGE_FILE_SYSTEM_TYPE := erofs

TARGET_COPY_OUT_SYSTEM_EXT := system_ext
TARGET_COPY_OUT_PRODUCT := product
TARGET_COPY_OUT_VENDOR := vendor
TARGET_COPY_OUT_ODM := odm
TARGET_COPY_OUT_SYSTEM_DLKM := system_dlkm
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm
TARGET_COPY_OUT_ODM_DLKM := odm_dlkm

# ==============================================================================
# Android Verified Boot (AVB 1.2 — verified from ro.boot.vbmeta.*)
# ==============================================================================
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3

BOARD_AVB_VBMETA_SYSTEM := system system_ext product
BOARD_AVB_VBMETA_SYSTEM_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_VBMETA_SYSTEM_ALGORITHM := SHA256_RSA2048
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX_LOCATION := 1

BOARD_AVB_VBMETA_VENDOR := vendor odm vendor_dlkm odm_dlkm
BOARD_AVB_VBMETA_VENDOR_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_VBMETA_VENDOR_ALGORITHM := SHA256_RSA2048
BOARD_AVB_VBMETA_VENDOR_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_VBMETA_VENDOR_ROLLBACK_INDEX_LOCATION := 2

BOARD_AVB_BOOT_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_BOOT_ALGORITHM := SHA256_RSA2048
BOARD_AVB_BOOT_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_BOOT_ROLLBACK_INDEX_LOCATION := 3

BOARD_AVB_INIT_BOOT_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_INIT_BOOT_ALGORITHM := SHA256_RSA2048
BOARD_AVB_INIT_BOOT_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_INIT_BOOT_ROLLBACK_INDEX_LOCATION := 4

BOARD_AVB_VENDOR_BOOT_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_VENDOR_BOOT_ALGORITHM := SHA256_RSA2048
BOARD_AVB_VENDOR_BOOT_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_VENDOR_BOOT_ROLLBACK_INDEX_LOCATION := 5

BOARD_AVB_DTBO_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_DTBO_ALGORITHM := SHA256_RSA2048
BOARD_AVB_DTBO_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_DTBO_ROLLBACK_INDEX_LOCATION := 6

# ==============================================================================
# Display & Graphics (1220x2712 AMOLED 120Hz, ARM Mali-G720 MC7, HWC 3.3 AIDL)
# ==============================================================================
TARGET_SCREEN_DENSITY := 520
TARGET_SCREEN_WIDTH := 1220
TARGET_SCREEN_HEIGHT := 2712
TARGET_USES_VULKAN := true
NUM_FRAMEBUFFER_SURFACE_BUFFERS := 3

# ==============================================================================
# Audio (MediaTek MT6899 AFE + MT6368 + SmartPA fs19xx + Dolby DAX3 AIDL)
# ==============================================================================
USE_XML_AUDIO_POLICY_CONF := 1
BOARD_SUPPORTS_SOUND_TRIGGER := true
AUDIO_FEATURE_ENABLED_EXTENDED_COMPRESS_FORMAT := true

# ==============================================================================
# Wi-Fi (MediaTek Gen4m MT6899 / CONNAC2x, Dual-Band Simultaneous ap0/ap1)
# ==============================================================================
BOARD_WLAN_DEVICE := MediaTek
WPA_SUPPLICANT_VERSION := VER_0_8_X
BOARD_WPA_SUPPLICANT_DRIVER := NL80211
BOARD_WPA_SUPPLICANT_PRIVATE_LIB := lib_driver_cmd_mt66xx
BOARD_HOSTAPD_DRIVER := NL80211
BOARD_HOSTAPD_PRIVATE_LIB := lib_driver_cmd_mt66xx
WIFI_DRIVER_FW_PATH_PARAM := "/dev/wmtWifi"
WIFI_DRIVER_FW_PATH_STA := "STA"
WIFI_DRIVER_FW_PATH_AP := "AP"
WIFI_DRIVER_FW_PATH_P2P := "P2P"
WIFI_DRIVER_STATE_CTRL_PARAM := "/dev/wmtWifi"
WIFI_DRIVER_STATE_ON := "1"
WIFI_DRIVER_STATE_OFF := "0"
WIFI_HIDL_FEATURE_DUAL_INTERFACE := true
WIFI_HIDL_UNIFIED_SUPPLICANT_SERVICE_RC_ENTRY := true

# ==============================================================================
# Properties
# ==============================================================================
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop
TARGET_ODM_PROP += $(DEVICE_PATH)/odm.prop

# ==============================================================================
# VINTF (Target FCM Level 202404 — Verified against live /vendor & /odm)
# ==============================================================================
DEVICE_MANIFEST_FILE := $(DEVICE_PATH)/configs/vintf/manifest.xml
DEVICE_MATRIX_FILE := $(DEVICE_PATH)/configs/vintf/compatibility_matrix.xml
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE := \
    $(DEVICE_PATH)/configs/vintf/device_framework_matrix.xml \
    $(wildcard hardware/mediatek/vintf/mediatek_framework_compatibility_matrix.xml) \
    $(wildcard hardware/xiaomi/vintf/xiaomi_framework_compatibility_matrix.xml)

# ==============================================================================
# SELinux
# ==============================================================================
include device/mediatek/sepolicy_vndr/SEPolicy.mk
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/private

# ==============================================================================
# Security Patch Level (matches live stock vendor OS4.0.3.1.XOJCN)
# ==============================================================================
VENDOR_SECURITY_PATCH := 2026-09-01

# ==============================================================================
# Include proprietary vendor BoardConfig when blobs are extracted
# ==============================================================================
-include vendor/xiaomi/rodin/BoardConfigVendor.mk
