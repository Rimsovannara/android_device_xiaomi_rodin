#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
# Recovery Bringup Reference (TWRP / OrangeFox / Lineage Recovery)
# Target: Xiaomi Redmi Turbo 4 / POCO X7 Pro (rodin / MT6899)
#
# All values below were verified 100% read-only on live Redmi Turbo 4 (24129RT7CC).
# NOTE: Because the source device has a locked bootloader, recovery boot and
#       touchscreen/decryption in recovery have NOT been live-tested yet.
#

# Display & Graphics (1220x2712 AMOLED, cutout height 130px, rounded radius 104px)
# Verified live sysfs: /sys/class/leds/lcd-backlight/max_brightness = 16383 (14-bit)
TW_THEME := portrait_hdpi
TARGET_RECOVERY_PIXEL_FORMAT := BGRA_8888
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_DEFAULT_BRIGHTNESS := 4096
TW_MAX_BRIGHTNESS := 16383
TW_SCREEN_BLANK_ON_BOOT := true
TW_STATUS_ICONS_ALIGN := center
TW_CUSTOM_CPU_POS := 300
TW_CUSTOM_CLOCK_POS := 70
TW_CUSTOM_BATTERY_POS := 800
TW_Y_OFFSET := 130
TW_H_OFFSET := -130
TW_ROUND_SCREEN := false

# Storage, Virtual A/B & FBE v2 Decryption
# Verified from live /vendor/etc/fstab.mt6899:
#   fileencryption=aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized
#   keydirectory=/metadata/vold/metadata_encryption
BOARD_USES_METADATA_PARTITION := true
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
BOARD_USES_QCOM_FBE_DECRYPTION := false
TW_PREPARE_DATA_MEDIA_EARLY := true
TW_USE_FSCRYPT_POLICY := 2
PLATFORM_VERSION := 15
PLATFORM_SECURITY_PATCH := 2099-12-31
VENDOR_SECURITY_PATCH := 2026-09-01

# Virtual A/B + vendor_boot v4 dual-ramdisk (recovery lives inside vendor_boot)
AB_OTA_UPDATER := true
BOARD_BOOT_HEADER_VERSION := 4
BOARD_INIT_BOOT_HEADER_VERSION := 4
BOARD_USES_RECOVERY_AS_BOOT := false
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
TW_INCLUDE_REPACKTOOLS := true
TW_INCLUDE_FASTBOOTD := true
TW_INCLUDE_RESETPROP := true
TW_INCLUDE_LIBRESETPROP := true
TW_LOAD_VENDOR_BOOT_MODULES := true
TW_LOAD_VENDOR_MODULES := "xiaomi_touch_rodin.ko goodix_core_rodin.ko focaltech_touch_rodin.ko haptic.ko si_haptic.ko aac_haptic.ko"

# USB & ADB (verified from live /vendor/build.prop)
# ro.recovery.usb.vid=18D1, adb.pid=D001, fastboot.pid=4EE0
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_USE_TOOLBOX := true

# Battery & Thermal
TW_CUSTOM_BATTERY_PATH := /sys/class/power_supply/battery
TW_NO_EXFAT_FUSE := false
TW_INCLUDE_NTFS_3G := true
TW_USE_SERIALNO_PROPERTY_FOR_DEVICE_ID := true
