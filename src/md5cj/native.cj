/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */

package md5cj
from cryptocj import utils.*
from std import io.*
from std import ffi.c.*

@c
public struct MD5_CTX {
    private init() {}

    var A: UInt32 = 0
    var B: UInt32 = 0
    var C: UInt32 = 0
    var D: UInt32 = 0
    var Nl: UInt32 = 0
    var Nh: UInt32 = 0

    var md5_data_0: UInt32 = 0
    var md5_data_1: UInt32 = 0
    var md5_data_2: UInt32 = 0
    var md5_data_3: UInt32 = 0
    var md5_data_4: UInt32 = 0
    var md5_data_5: UInt32 = 0
    var md5_data_6: UInt32 = 0
    var md5_data_7: UInt32 = 0
    var md5_data_8: UInt32 = 0
    var md5_data_9: UInt32 = 0
    var md5_data_10: UInt32 = 0
    var md5_data_11: UInt32 = 0
    var md5_data_12: UInt32 = 0
    var md5_data_13: UInt32 = 0
    var md5_data_14: UInt32 = 0
    var md5_data_15: UInt32 = 0
    var num: UInt32 = 0
}

foreign func MD5_Init(c: CPointer<MD5_CTX>): Int32

foreign func MD5_Update(c: CPointer<MD5_CTX>, data: CPointer<UInt8>, len: Int32): Int32

foreign func MD5_Final(md: CPointer<UInt8>, c: CPointer<MD5_CTX>): Int32

foreign func MD5(d: CString, n: Int32, md: CPointer<UInt8>): CString

foreign func malloc(size: UIntNative): CPointer<Unit>

public func cjMd5Update(c: MD5CTX, data: Array<UInt8>, len: Int32): Unit {    
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    let ret = unsafe { MD5_Update(c.md5ptr, p.pointer, len) }
    if(ret != 1) {
        throw CryptoException("md5Update error")
    }
    unsafe { releaseArrayRawData(p) }
}

public func cjMd5Final(md: Array<UInt8>, c: MD5CTX): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { MD5_Final(p1.pointer, c.md5ptr) }
    if(ret != 1) {
        throw CryptoException("md5Final error")
    }
    unsafe { releaseArrayRawData(p1) }
}

public func cjMd5(d: String, n: Int32, md: Array<UInt8>): Unit {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    unsafe { MD5(CString(d), n, p.pointer).toString() }
    unsafe { releaseArrayRawData(p) }
}

