# Xiaomi Camera Integration for Mi 10T / Mi 10T Pro (`apollon`)

Device-side integration layer for **MIUI Camera (`com.android.camera`)** on **Xiaomi Mi 10T / Mi 10T Pro (`apollo` / `apollon`)** running **AxionOS / LineageOS 23.2 (Android 16)**.

## What This Repository Provides
- `miuicamera.mk`: Product configuration, permissions, sysconfig, and `camxoverridesettings.txt`
- `configs/device_features/apollo.xml`: Device feature flags (`apollo.xml` and `apollopro.xml`) including 108MP/manual/Pro mode, 4K, HFR, and watermarks
- `configs/vintf/misys_compatibility_matrix.xml`: Framework compatibility matrix entries for `vendor.xiaomi.hardware.misys` (`1.0`–`4.0`)
- `sepolicy/camera/`: SELinux policies aligned for Android 16 (`platform_app` / `platform_app_36`)
- `shims/`: Compatibility shims (`libgui_camera_shim`, `libgui_shim_miuicamera`, `libcamera_metadata_shim_apollo`)
- `rro_overlays/MiuiCameraOverlay/`: RRO overlay for `com.android.camera`

## Integration

### 1. Clone Device & Vendor Camera Repositories
```bash
git clone https://github.com/w4hyuaja/android_device_xiaomi_camera.git -b main device/xiaomi/camera
git clone https://gitlab.com/murtazakolachi/vendor_xiaomi_camera.git -b main vendor/xiaomi/camera
git -C vendor/xiaomi/camera lfs pull
```

> **Note for `apollon` (`lineage-23.2`):** Ensure `vendor/xiaomi/camera/Android.bp` imports `"vendor/xiaomi/apollon"` and `"vendor/xiaomi/sm8250-common"` in `soong_namespace` and sets `check_elf_files: false` on `libcameraimpl`.

### 2. Wire Into Device Tree
In `device/xiaomi/apollon/device.mk`:
```makefile
# MIUI Camera (replaces Aperture)
$(call inherit-product-if-exists, device/xiaomi/camera/miuicamera.mk)
```

In `device/xiaomi/apollon/BoardConfig.mk`:
```makefile
# MiuiCamera VINTF compatibility matrix
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += \
    device/xiaomi/camera/configs/vintf/misys_compatibility_matrix.xml
```

## Credits
- Xiaomi (`apollo` stock firmware blobs & MIUI Camera)
- LineageOS (`sm8250-common` & `apollon` device trees)
- Upstream `device_xiaomi_camera` / `vendor_xiaomi_camera` mod & bring-up contributors
