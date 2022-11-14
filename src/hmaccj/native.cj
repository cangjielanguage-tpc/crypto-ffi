/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */

package hmaccj
from cryptocj import utils.*
from std import io.*
from std import ffi.c.*

foreign func HMAC_CTX_new_c(): UInt64

foreign func HMAC_Init_c(ctx: UInt64, key: CPointer<UInt8>, len: Int32, algorithm: CString): Int32

foreign func HMAC_Update_c(ctx: UInt64, data: CPointer<UInt8>, len: Int32): Int32

foreign func HMAC_Final_c(ctx: UInt64, md: CPointer<UInt8>, len: UInt32): Int32

foreign func HMAC_c(algorithm: CString, key: CPointer<UInt8>, key_len: Int32,
                    data: CPointer<UInt8>, data_len: Int32,
                    md: CPointer<UInt8>, md_len: UInt32): CPointer<UInt8>

public func hmacInitC(ctx: UInt64, key: Array<UInt8>, len: Int32, algorithm: String): Int32 {
    let keyptr: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(key) }
    let res = unsafe { HMAC_Init_c(ctx, keyptr.pointer, len, CString(algorithm)) }
    unsafe { releaseArrayRawData(keyptr) }
    return res
}

public func hmacUpdateC(ctx: UInt64, data: Array<UInt8>, len: Int32): Int32 {    
    let dataptr: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    let res = unsafe { HMAC_Update_c(ctx, dataptr.pointer, len) }
    unsafe { releaseArrayRawData(dataptr) }
    return res
}

public func hmacFinalC(ctx: UInt64, md: Array<UInt8>, len: UInt32): Int32 {
    let mdptr: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var res = unsafe { HMAC_Final_c(ctx, mdptr.pointer, len) }
    unsafe { releaseArrayRawData(mdptr) }
    return res
}

public func hmacC(algorithm: AlgorithmType, key: Array<UInt8>, key_len: Int32,
                    data: Array<UInt8>, data_len: Int32,
                    md: Array<UInt8>, md_len: UInt32): Unit {
    let keyptr: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(key) }
    let dataptr: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    let mdptr: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    let res = unsafe { HMAC_c(CString(algorithm.toString()), keyptr.pointer, key_len, dataptr.pointer, data_len, mdptr.pointer, md_len) }
    unsafe { releaseArrayRawData(keyptr) }
    unsafe { releaseArrayRawData(dataptr) }
    unsafe { releaseArrayRawData(mdptr) }
}

