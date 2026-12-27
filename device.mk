#
# Copyright (C) 2023-2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from the proprietary version
$(call inherit-product, vendor/xiaomi/miuicamera-sweet/miuicamera-sweet-vendor.mk)

# Overlays
PRODUCT_PACKAGES += \
    MiuiCameraOverlay

# Priv-app permission
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/privapp-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-miuicamera.xml

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Sysconfig
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/miuicamera-hiddenapi-package-allowlist.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/sysconfig/miuicamera-hiddenapi-package-allowlist.xml

PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.bodyslim.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.bodyslim.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.capbokeh.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.capbokeh.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.dc.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.dc.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.depurple.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.depurple.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.hdr.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.hdr.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.ldc.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.ldc.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.memcpy.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.memcpy.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.miaideblur.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.miaideblur.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.miaiie.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.miaiie.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.miflaw.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.miflaw.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.mifragment.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.mifragment.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.misegment.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.misegment.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.skinbeautifier.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.skinbeautifier.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.sr.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.sr.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.supernight.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.supernight.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/com.xiaomi.plugin.superportrait.so:$(TARGET_COPY_OUT_VENDOR)/lib64/com.xiaomi.plugin.superportrait.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/libmiai_deblur.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libmiai_deblur.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/lib_sr_models.so:$(TARGET_COPY_OUT_VENDOR)/lib64/lib_sr_models.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/libsdk_sr.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libsdk_sr.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/libarcsat.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libarcsat.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/libalCFR.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libalCFR.so
PRODUCT_COPY_FILES += vendor/xiaomi/miuicamera-sweet/proprietary/vendor/lib64/libmiai_portraitsupernight.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libmiai_portraitsupernight.so
