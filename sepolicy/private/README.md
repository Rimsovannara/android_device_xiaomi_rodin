# SEPolicy Notes for `rodin` (`MT6899`)

- Stock SEPolicy version on live `rodin` (`OS4.0.3.1.XOJCN` vendor): **`202404`** (Android 15).
- Stock vendor ships:
  - `/vendor/etc/selinux/vendor_sepolicy.cil` (`1,628,606` bytes)
  - `/vendor/etc/selinux/vendor_file_contexts` (`134,433` bytes)
  - `/vendor/etc/selinux/vendor_property_contexts` (`77,937` bytes)
  - `/vendor/etc/selinux/vendor_service_contexts` (`18,999` bytes)
  - `/odm/etc/selinux/odm_sepolicy.cil` (`905` bytes)
- Standard MediaTek SEPolicy rules are imported via `device/mediatek/sepolicy_vndr/SEPolicy.mk` in `BoardConfig.mk`.
- During initial bringup on an unlocked device, boot with `androidboot.selinux=permissive` (or `BOARD_KERNEL_CMDLINE += androidboot.selinux=permissive`), collect `audit2allow` denials from `dmesg` / `logcat`, and refine `sepolicy/vendor/` and `sepolicy/private/` before switching back to `enforcing`.
