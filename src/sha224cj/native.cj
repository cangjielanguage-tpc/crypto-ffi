/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */
package sha224cj
from std import io.*
from std import ffi.c.*

@c
public struct SHA256_CTX {
    var N1: UInt32 = 0
    var Nh: UInt32 = 0
    var num: UInt32 = 0
    var md_len: UInt32 = 0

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

    var sha224_h_0: UInt32 = 0
    var sha224_h_1: UInt32 = 0
    var sha224_h_2: UInt32 = 0
    var sha224_h_3: UInt32 = 0
    var sha224_h_4: UInt32 = 0
    var sha224_h_5: UInt32 = 0
    var sha224_h_6: UInt32 = 0
    var sha224_h_7: UInt32 = 0


    public prop var data: Array<UInt32> {
        get() {
            [sha224_data_0, sha224_data_1, sha224_data_2, sha224_data_3, sha224_data_4, sha224_data_5, sha224_data_6, sha224_data_7, sha224_data_8, 
            sha224_data_9, sha224_data_10, sha224_data_11, sha224_data_12, sha224_data_13, sha224_data_14, sha224_data_15]
        }
        set(value) {
            if (value.size < 16) {
                println("value.size = ${value.size}")
                return
            }
            sha224_data_0 = value[0]
            sha224_data_1 = value[1]
            sha224_data_2 = value[2]
            sha224_data_3 = value[3]
            sha224_data_4 = value[4]
            sha224_data_5 = value[5]
            sha224_data_6 = value[6]
            sha224_data_7 = value[7]
            sha224_data_8 = value[8]
            sha224_data_9 = value[9] 
            sha224_data_10 = value[10] 
            sha224_data_11 = value[11] 
            sha224_data_12 = value[12] 
            sha224_data_13 = value[13] 
            sha224_data_14 = value[14] 
            sha224_data_15 = value[15]
        }
    }

    public prop var h: Array<UInt32> {
        get() {
            [sha224_h_0, sha224_h_1, sha224_h_2, sha224_h_3, sha224_h_4, sha224_h_5, sha224_h_6, sha224_h_7]
        }
        set(value) {
            if (value.size < 8) {
                println("value.size = ${value.size}")
                return
            }
            sha224_h_0 = value[0]
            sha224_h_1 = value[1]
            sha224_h_2 = value[2]
            sha224_h_3 = value[3]
            sha224_h_4 = value[4]
            sha224_h_5 = value[5]
            sha224_h_6 = value[6]
            sha224_h_7 = value[7]
        }
    }
}

foreign func SHA224_Init(c: CPointer<SHA256_CTX>): Int32

foreign func SHA224_Update(c: CPointer<SHA256_CTX>, data: CPointer<UInt8>, len: Int32): Int32

foreign func SHA224_Final(md: CPointer<UInt8>, c: CPointer<SHA256_CTX>): Int32

foreign func SHA224(d: CString, n: Int32, md: CPointer<UInt8>): CString

foreign func malloc(size: UIntNative): CPointer<Unit>

public func cjSha224Update(c: SHA224CTX, data: Array<UInt8>, len: Int32): Int32 {    
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    let ret = unsafe { SHA224_Update(c.ptr, p.pointer, len) }
    unsafe { releaseArrayRawData(p) }

    return ret
}

public func cjSha224Final(md: Array<UInt8>, c: SHA224CTX): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { SHA224_Final(p1.pointer, c.ptr) }
    return ret
}

public func cj_SHA224(d: String, n: Int32, md: Array<UInt8>): String {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { SHA224(CString(d), n, p.pointer).toString() }
    return ret
}

