/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */

package hmaccj

foreign func HMAC_CTX_new_c(): UInt64

foreign func HMAC_Init_c(ctx: UInt64, key: CPointer<UInt8>, len: Int32, algorithm: CString): Int32

foreign func HMAC_Update_c(ctx: UInt64, data: CPointer<UInt8>, len: Int32): Int32

foreign func HMAC_Final_c(ctx: UInt64, md: CPointer<UInt8>, len: UInt32): Int32

foreign func HMAC_c(algorithm: CString, key: CPointer<UInt8>, key_len: Int32,
                    data: CPointer<UInt8>, data_len: UInt64,
                    md: CPointer<UInt8>, md_len: UInt32): CPointer<UInt8>
