/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */
package sha224cj
from cryptocj import utils.*
from std import io.*
from std import ffi.c.*

@c
public struct SHA256_CTX {
    var N1: UInt32 = 0
    var Nh: UInt32 = 0
    var sha224_h_0: UInt32 = 0
    var sha224_h_1: UInt32 = 0
    var sha224_h_2: UInt32 = 0
    var sha224_h_3: UInt32 = 0
    var sha224_h_4: UInt32 = 0
    var sha224_h_5: UInt32 = 0
    var sha224_h_6: UInt32 = 0
    var sha224_h_7: UInt32 = 0
    var sha224_data_0: UInt32 = 0
    var sha224_data_1: UInt32 = 0
    var sha224_data_2: UInt32 = 0
    var sha224_data_3: UInt32 = 0
    var sha224_data_4: UInt32 = 0
    var sha224_data_5: UInt32 = 0
    var sha224_data_6: UInt32 = 0
    var sha224_data_7: UInt32 = 0
    var sha224_data_8: UInt32 = 0
    var sha224_data_9: UInt32 = 0
    var sha224_data_10: UInt32 = 0
    var sha224_data_11: UInt32 = 0
    var sha224_data_12: UInt32 = 0
    var sha224_data_13: UInt32 = 0
    var sha224_data_14: UInt32 = 0
    var sha224_data_15: UInt32 = 0
    var num: UInt32 = 0
    var md_len: UInt32 = 0 
}

foreign func SHA224_Init(c: CPointer<SHA256_CTX>): Int32

foreign func SHA224_Update(c: CPointer<SHA256_CTX>, data: CPointer<UInt8>, len: Int32): Int32

foreign func SHA224_Final(md: CPointer<UInt8>, c: CPointer<SHA256_CTX>): Int32

foreign func SHA224(d: CString, n: Int32, md: CPointer<UInt8>): CString

foreign func malloc(size: UIntNative): CPointer<Unit>

public func cjSha224Update(c: SHA224CTX, data: Array<UInt8>, len: Int32): Unit {    
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    let ret = unsafe { SHA224_Update(c.ptr, p.pointer, len) }
    if(ret != 1) {
        throw CryptoException("Update error")
    }
    unsafe { releaseArrayRawData(p) }
}

public func cjSha224Final(md: Array<UInt8>, c: SHA224CTX): Unit {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { SHA224_Final(p.pointer, c.ptr) }
    if(ret != 1) {
        throw CryptoException("Final error")
    }
    unsafe { releaseArrayRawData(p) }
}

public func cj_SHA224(d: String, n: Int32, md: Array<UInt8>): Unit {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    unsafe { SHA224(CString(d), n, p.pointer).toString() }
    unsafe { releaseArrayRawData(p) }
}

