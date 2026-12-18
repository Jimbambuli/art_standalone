/*
 * Copyright (C) 2023 The Android Open Source Project
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package com.android.icu;

/**
 * The flag names of external/icu/icu.aconfig (package com.android.icu), as the java_aconfig_library
 * icu_aconfig_flags_lib generates them for core-icu4j. android_icu4j refers to them only in
 * {@code @FlaggedApi} annotations.
 *
 * @hide
 */
public final class Flags {
    public static final String FLAG_ICU_V_API = "com.android.icu.icu_v_api";
    public static final String FLAG_ICU_25Q2_API = "com.android.icu.icu_25q2_api";
    public static final String FLAG_TELEPHONY_LOOKUP_MCC_EXTENSION =
            "com.android.icu.telephony_lookup_mcc_extension";

    private Flags() {}
}
