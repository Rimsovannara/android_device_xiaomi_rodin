/*
 * SPDX-FileCopyrightText: The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 *
 * Regional SKU property override library for Xiaomi Redmi Turbo 4 / POCO X7 Pro (rodin)
 * Reads bootloader hardware code (ro.boot.hwc) at early init and applies matching
 * brand, model, marketname, cert, and build fingerprint across all partitions.
 */

#include <cstdlib>
#include <string>
#include <vector>

#define _REALLY_INCLUDE_SYS__SYSTEM_PROPERTIES_H_
#include <sys/_system_properties.h>

#include <android-base/properties.h>

using android::base::GetProperty;

namespace {

struct DeviceVariant {
    std::string hwc;
    std::string brand;
    std::string device;
    std::string model;
    std::string marketname;
    std::string cert;
    std::string fingerprint;
    std::string description;
};

void property_override(const std::string& prop, const std::string& value, bool add = true) {
    auto pi = const_cast<prop_info*>(__system_property_find(prop.c_str()));
    if (pi != nullptr) {
        __system_property_update(pi, value.c_str(), value.length());
    } else if (add) {
        __system_property_add(prop.c_str(), prop.length(), value.c_str(), value.length());
    }
}

void set_ro_build_prop(const std::string& prop, const std::string& value, bool product = true) {
    static const std::vector<std::string> ro_prop_sources = {
        "",
        "bootimage.",
        "odm.",
        "odm_dlkm.",
        "product.",
        "system.",
        "system_dlkm.",
        "system_ext.",
        "vendor.",
        "vendor_dlkm.",
    };

    for (const auto& source : ro_prop_sources) {
        const std::string key = product
            ? ("ro.product." + source + prop)
            : ("ro." + source + "build." + prop);
        property_override(key, value, false);
    }
}

void apply_variant(const DeviceVariant& v) {
    set_ro_build_prop("brand", v.brand);
    set_ro_build_prop("device", v.device);
    set_ro_build_prop("model", v.model);
    set_ro_build_prop("marketname", v.marketname);
    set_ro_build_prop("cert", v.cert);
    set_ro_build_prop("fingerprint", v.fingerprint, false);

    property_override("ro.build.description", v.description);
    property_override("ro.product.mod_device", v.hwc == "CN" ? "rodin" : "rodin_global");
    property_override("bluetooth.device.default_name", v.marketname);
    property_override("vendor.usb.product_string", v.marketname);
}

}  // namespace

void vendor_load_properties() {
    const std::string hwc = GetProperty("ro.boot.hwc", "CN");

    if (hwc == "GL") {
        // POCO X7 Pro (Global)
        apply_variant({
            .hwc = "GL",
            .brand = "POCO",
            .device = "rodin",
            .model = "2412DPC0AG",
            .marketname = "POCO X7 Pro",
            .cert = "2412DPC0AG",
            .fingerprint = "POCO/rodin_global/rodin:15/AP3A.240905.015.A2/OS2.0.2.0.VOJMIXM:user/release-keys",
            .description = "rodin_global-user 15 AP3A.240905.015.A2 OS2.0.2.0.VOJMIXM release-keys",
        });
    } else if (hwc == "IN") {
        // POCO X7 Pro (India)
        apply_variant({
            .hwc = "IN",
            .brand = "POCO",
            .device = "rodin",
            .model = "2412DPC0AI",
            .marketname = "POCO X7 Pro",
            .cert = "2412DPC0AI",
            .fingerprint = "POCO/rodin_in/rodin:15/AP3A.240905.015.A2/OS2.0.2.0.VOJINXM:user/release-keys",
            .description = "rodin_in-user 15 AP3A.240905.015.A2 OS2.0.2.0.VOJINXM release-keys",
        });
    } else {
        // Redmi Turbo 4 (China — verified directly on live 24129RT7CC)
        apply_variant({
            .hwc = "CN",
            .brand = "Redmi",
            .device = "rodin",
            .model = "24129RT7CC",
            .marketname = "REDMI Turbo 4",
            .cert = "24129RT7CC",
            .fingerprint = "Redmi/rodin/rodin:15/AP3A.240905.015.A2/OS4.0.3.1.XOJCN:user/release-keys",
            .description = "rodin-user 15 AP3A.240905.015.A2 OS4.0.3.1.XOJCN release-keys",
        });
    }
}
