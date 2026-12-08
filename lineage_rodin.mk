#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from rodin device configuration
$(call inherit-product, device/xiaomi/rodin/device.mk)

# Inherit common LineageOS stuff
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Product identity (Redmi Turbo 4 CN — 24129RT7CC; Global/India variant is POCO X7 Pro)
PRODUCT_NAME := lineage_rodin
PRODUCT_DEVICE := rodin
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := 24129RT7CC

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# Verified stock vendor build fingerprint (Android 15 vendor base AP3A.240905.015.A2)
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="rodin-user 15 AP3A.240905.015.A2 OS4.0.3.1.XOJCN release-keys" \
    BuildFingerprint=Redmi/rodin/rodin:15/AP3A.240905.015.A2/OS4.0.3.1.XOJCN:user/release-keys \
    DeviceName=rodin \
    DeviceProduct=rodin \
    MarketName="REDMI Turbo 4"
