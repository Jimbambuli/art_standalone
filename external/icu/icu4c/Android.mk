#
# ICU4C of Android 16 (external/icu, android-16.0.0_r4, ICU 76.1) for the host build.
#
# As in the I18n APEX, libicuuc and libicui18n are the public native ICU libraries (public.libraries.android.txt)
# and read the same data file as android_icu4j: stubdata/icudt76l.dat, mapped by libjavacore (udata_setCommonData).
# The sonames carry the major version as upstream ICU's do, so that they never stand in for another ICU of the
# host: its symbols have that version's suffix (U_ICU_VERSION_SUFFIX), these have _76.
#

LOCAL_PATH := $(call my-dir)

icu4c_cflags := \
    -D_REENTRANT \
    -O3 \
    -fvisibility=hidden \
    -DUCONFIG_USE_ML_PHRASE_BREAKING=1 \
    -Wno-deprecated-declarations \
    -Wno-unused-parameter

icu4c_includes := \
    $(LOCAL_PATH)/source/common \
    $(LOCAL_PATH)/../android_icu4c/include \
    $(LOCAL_PATH)/../libandroidicuinit/include

# libicuuc: AOSP links libandroidicuinit and libicuuc_stubdata into it (whole_static_libs on the host).
include $(CLEAR_VARS)
LOCAL_MODULE := libicuuc
LOCAL_MODULE_TAGS := optional
LOCAL_SRC_FILES := \
    $(patsubst $(LOCAL_PATH)/%,%,$(wildcard $(LOCAL_PATH)/source/common/*.cpp)) \
    source/stubdata/stubdata.cpp \
    ../libandroidicuinit/IcuRegistration.cpp \
    ../libandroidicuinit/android_icu_init.cpp
LOCAL_C_INCLUDES := $(icu4c_includes)
LOCAL_CFLAGS := $(icu4c_cflags) -DU_COMMON_IMPLEMENTATION
LOCAL_LDFLAGS := -Wl,-soname,libicuuc.so.76
LOCAL_LDLIBS := -ldl -lpthread
include $(BUILD_HOST_SHARED_LIBRARY)

include $(CLEAR_VARS)
LOCAL_MODULE := libicui18n
LOCAL_MODULE_TAGS := optional
LOCAL_SRC_FILES := $(patsubst $(LOCAL_PATH)/%,%,$(wildcard $(LOCAL_PATH)/source/i18n/*.cpp))
LOCAL_C_INCLUDES := $(icu4c_includes) $(LOCAL_PATH)/source/i18n
LOCAL_CFLAGS := $(icu4c_cflags) -DU_I18N_IMPLEMENTATION
LOCAL_LDFLAGS := -Wl,-soname,libicui18n.so.76
LOCAL_SHARED_LIBRARIES := libicuuc
include $(BUILD_HOST_SHARED_LIBRARY)
