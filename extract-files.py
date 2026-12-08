#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
# Proprietary blob extractor for Xiaomi Redmi Turbo 4 / POCO X7 Pro (rodin / MT6899)
# Uses LineageOS tools/extract-utils (Python v2 extract-utils).
#
# Usage:
#   ./extract-files.py                  # Extract over ADB from rooted/recovery device
#   ./extract-files.py /path/to/dump    # Extract from unpacked stock firmware directory
#

from extract_utils.fixups_blob import (
    blob_fixups_user_type,
)
from extract_utils.fixups_lib import (
    lib_fixup_remove,
    lib_fixups,
    lib_fixups_user_type,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'device/xiaomi/rodin',
    'hardware/mediatek',
    'hardware/xiaomi',
]


def lib_fixup_vendor_suffix(lib: str, partition: str, *args, **kwargs):
    return f'{lib}_{partition}' if partition == 'vendor' else None


lib_fixups: lib_fixups_user_type = {
    **lib_fixups,
    (
        'vendor.mediatek.hardware.videotelephony@1.0',
    ): lib_fixup_vendor_suffix,
    (
        'libsink',
    ): lib_fixup_remove,
}

# Keep blob_fixups free of unverified patchelf hooks: stock rodin ships an
# Android 15 (API 202404) 64-bit-only vendor. Add targeted patchelf hooks here
# ONLY when confirmed by linker/logcat during bringup on an unlocked device.
blob_fixups: blob_fixups_user_type = {}

module = ExtractUtilsModule(
    'rodin',
    'xiaomi',
    blob_fixups=blob_fixups,
    lib_fixups=lib_fixups,
    namespace_imports=namespace_imports,
    add_firmware_proprietary_file=False,
)

if __name__ == '__main__':
    utils = ExtractUtils.device(module)
    utils.run()
