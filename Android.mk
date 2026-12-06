LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),nx513j)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif
