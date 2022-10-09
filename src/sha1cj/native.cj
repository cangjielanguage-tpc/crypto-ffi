/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */
package sha1cj
from cryptocj import utils.*
from std import io.*
from std import ffi.c.*

@c
public struct SHA_CTX {
    var h0: UInt32 = 0
    var h1: UInt32 = 0
    var h2: UInt32 = 0
    var h3: UInt32 = 0
    var h4: UInt32 = 0
    var N1: UInt32 = 0
    var Nh: UInt32 = 0
    var sha_data_0: UInt32 = 0
    var sha_data_1: UInt32 = 0
    var sha_data_2: UInt32 = 0
    var sha_data_3: UInt32 = 0
    var sha_data_4: UInt32 = 0
    var sha_data_5: UInt32 = 0
    var sha_data_6: UInt32 = 0
    var sha_data_7: UInt32 = 0
    var sha_data_8: UInt32 = 0
    var sha_data_9: UInt32 = 0
    var sha_data_10: UInt32 = 0
    var sha_data_11: UInt32 = 0
    var sha_data_12: UInt32 = 0
    var sha_data_13: UInt32 = 0
    var sha_data_14: UInt32 = 0
    var sha_data_15: UInt32 = 0
    var num: UInt32 = 0
}

foreign func SHA1_Init(c: CPointer<SHA_CTX>): Int32

foreign func SHA1_Update(c: CPointer<SHA_CTX>, data: CPointer<UInt8>, len: Int32): Int32

foreign func SHA1_Final(md: CPointer<UInt8>, c: CPointer<SHA_CTX>): Int32

foreign func SHA1(d: CString, n: Int32, md: CPointer<UInt8>): CString

foreign func malloc(size: UIntNative): CPointer<Unit>

foreign func free(p: CPointer<Int32>): Unit

public func cjSha1Update(c: SHACTX, data: Array<UInt8>, len: Int32): Unit {    
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    let ret = unsafe { SHA1_Update(c.ptr, p.pointer, len) }
    if(ret != 1) {
        throw CryptoException("Update error")
    }
    unsafe { releaseArrayRawData(p) }
}

public func cjSha1Final(md: Array<UInt8>, c: SHACTX): Unit {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { SHA1_Final(p.pointer, c.ptr) }
    if(ret != 1) {
        throw CryptoException("Final error")
    }
    unsafe { releaseArrayRawData(p) }
}

public func cjSha1(d: String, n: Int32, md: Array<UInt8>): Unit {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    unsafe { SHA1(CString(d), n, p.pointer).toString() }
    unsafe { releaseArrayRawData(p) }
}

