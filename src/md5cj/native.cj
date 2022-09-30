/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */

package md5cj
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

    public prop var data: Array<UInt32> {
        get() {
            [md5_data_0, md5_data_1, md5_data_2, md5_data_3, md5_data_4, md5_data_5, md5_data_6, md5_data_7, md5_data_8, 
            md5_data_9, md5_data_10, md5_data_11, md5_data_12, md5_data_13, md5_data_14, md5_data_15]
        }
        set(value) {
            if (value.size < 16) {
                println("value.size = ${value.size}")
                return
            }
            md5_data_0 = value[0]
            md5_data_1 = value[1]
            md5_data_2 = value[2]
            md5_data_3 = value[3]
            md5_data_4 = value[4]
            md5_data_5 = value[5]
            md5_data_6 = value[6]
            md5_data_7 = value[7]
            md5_data_8 = value[8]
            md5_data_9 = value[9] 
            md5_data_10 = value[10] 
            md5_data_11 = value[11] 
            md5_data_12 = value[12] 
            md5_data_13 = value[13] 
            md5_data_14 = value[14] 
            md5_data_15 = value[15] 
        }
    }

}

foreign func MD5_Init(c: CPointer<MD5_CTX>): Int32

foreign func MD5_Update(c: CPointer<MD5_CTX>, data: CPointer<UInt8>, len: Int32): Int32

foreign func MD5_Final(md: CPointer<UInt8>, c: CPointer<MD5_CTX>): Int32

foreign func MD5(d: CString, n: Int32, md: CPointer<UInt8>): CString

foreign func malloc(size: UIntNative): CPointer<Unit>

public func cjMd5Update(c: MD5CTX, data: Array<UInt8>, len: Int32): Int32 {    
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    let ret = unsafe { MD5_Update(c.md5ptr, p.pointer, len) }
    unsafe { releaseArrayRawData(p) }

    return ret
}

public func cjMd5Final(md: Array<UInt8>, c: MD5CTX): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { MD5_Final(p1.pointer, c.md5ptr) }
    return ret
}

public func cjMd5(d: String, n: Int32, md: Array<UInt8>): String {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { MD5(CString(d), n, p.pointer).toString() }
    return ret
}

