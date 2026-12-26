#
# Copyright (C) 2017 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

LOCAL_PATH := device/samsung/n8000

DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# Keep the USB transport in its SELinux domain on enforcing debug builds.
ifeq ($(TARGET_BUILD_VARIANT),userdebug)
$(call soong_config_set,lineage_adbd,debug_usb_transport,true)
endif

# Rootdir
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/init.target.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.target.rc

# HIDL
DEVICE_MANIFEST_FILE := $(LOCAL_PATH)/manifest.xml

# RIL
PRODUCT_PACKAGES += \
    libril \
    libsecril-client \
    libsecril-client-sap \
	libsecril-shim

$(call inherit-product-if-exists, vendor/samsung/n8000/n8000-vendor.mk)

# Vendor properties
-include $(LOCAL_PATH)/vendor_prop.mk