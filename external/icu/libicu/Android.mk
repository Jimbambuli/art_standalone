#
# libicu of Android 16 (external/icu/libicu): the NDK ICU API (API level 31 and later), unversioned C functions
# that call libicuuc's and libicui18n's (shim.cpp), exported with libicu.map.txt as on the device.
#

LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := libicu
LOCAL_MODULE_TAGS := optional
LOCAL_SRC_FILES := src/shim.cpp
LOCAL_C_INCLUDES := \
    $(LOCAL_PATH)/../icu4c/source/common \
    $(LOCAL_PATH)/../icu4c/source/i18n \
    $(LOCAL_PATH)/../android_icu4c/include
LOCAL_CFLAGS := -DU_SHOW_CPLUSPLUS_API=0 -DU_SHOW_CPLUSPLUS_HEADER_API=0 -Wno-deprecated-declarations
LOCAL_LDFLAGS := -Wl,-soname,libicu.so.76 -Wl,--version-script,$(LOCAL_PATH)/libicu.map.txt
LOCAL_SHARED_LIBRARIES := libicuuc libicui18n
include $(BUILD_HOST_SHARED_LIBRARY)
