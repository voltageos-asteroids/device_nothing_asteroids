#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from asteroids device
$(call inherit-product, device/nothing/asteroids/device.mk)

# Read by vendor/rr before the inherit below.
TARGET_EXCLUDES_AUDIOFX := true
TARGET_HAS_UDFPS := true
WITH_GMS := true
WITH_DUCK_RKP := true
RR_MAINTAINER := Aniket

# envsetup accepts rr_* . Set the codename here as well so the version
# string is asteroids even if lunch was not used.
LINEAGE_BUILD := asteroids

# Inherit from common lineage configuration
$(call inherit-product, vendor/rr/config/common_full_phone.mk)

PRODUCT_NAME := rr_asteroids
PRODUCT_DEVICE := asteroids
PRODUCT_MANUFACTURER := Nothing
PRODUCT_BRAND := Nothing
PRODUCT_MODEL := A059

PRODUCT_GMS_CLIENTID_BASE := android-nothing

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="qssi_64-user 17 CQ2A.260522.002-CP2A.260605.016 2610232146 release-keys" \
    BuildFingerprint=Nothing/Asteroids/Asteroids:17/CQ2A.260522.002-CP2A.260605.016/2610232146:user/release-keys \
    DeviceName=Asteroids \
    DeviceProduct=Asteroids \
    SystemDevice=Asteroids \
    SystemName=Asteroids
