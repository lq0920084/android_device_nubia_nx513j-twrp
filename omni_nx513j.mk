# TWRP for Nubia Z9 Max (NX513J)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product, vendor/omni/config/common.mk)

PRODUCT_DEVICE := nx513j
PRODUCT_NAME := omni_nx513j
PRODUCT_BRAND := nubia
PRODUCT_MODEL := NX513J
PRODUCT_MANUFACTURER := nubia
PRODUCT_RELEASE_NAME := Nubia Z9 Max

# Report the device as NX513J (stock and CM13 zips assert on it)
PRODUCT_BUILD_PROP_OVERRIDES += \
    TARGET_DEVICE=NX513J \
    PRODUCT_NAME=NX513J
