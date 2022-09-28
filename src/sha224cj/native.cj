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

    var data_0: UInt32 = 0
    var data_1: UInt32 = 0
    var data_2: UInt32 = 0
    var data_3: UInt32 = 0
    var data_4: UInt32 = 0
    var data_5: UInt32 = 0
    var data_6: UInt32 = 0
    var data_7: UInt32 = 0
    var data_8: UInt32 = 0
    var data_9: UInt32 = 0
    var data_10: UInt32 = 0
    var data_11: UInt32 = 0
    var data_12: UInt32 = 0
    var data_13: UInt32 = 0
    var data_14: UInt32 = 0
    var data_15: UInt32 = 0

    var h_0: UInt32 = 0
    var h_1: UInt32 = 0
    var h_2: UInt32 = 0
    var h_3: UInt32 = 0
    var h_4: UInt32 = 0
    var h_5: UInt32 = 0
    var h_6: UInt32 = 0
    var h_7: UInt32 = 0


    public prop var data: Array<UInt32> {
        get() {
            [data_0, data_1, data_2, data_3, data_4, data_5, data_6, data_7, data_8, 
            data_9, data_10, data_11, data_12, data_13, data_14, data_15]
        }
        set(value) {
            if (value.size < 16) {
                println("value.size = ${value.size}")
                return
            }
            data_0 = value[0]
            data_1 = value[1]
            data_2 = value[2]
            data_3 = value[3]
            data_4 = value[4]
            data_5 = value[5]
            data_6 = value[6]
            data_7 = value[7]
            data_8 = value[8]
            data_9 = value[9] 
            data_10 = value[10] 
            data_11 = value[11] 
            data_12 = value[12] 
            data_13 = value[13] 
            data_14 = value[14] 
            data_15 = value[15]
        }
    }

    public prop var h: Array<UInt32> {
        get() {
            [h_0, h_1, h_2, h_3, h_4, h_5, h_6, h_7]
        }
        set(value) {
            if (value.size < 8) {
                println("value.size = ${value.size}")
                return
            }
            h_0 = value[0]
            h_1 = value[1]
            h_2 = value[2]
            h_3 = value[3]
            h_4 = value[4]
            h_5 = value[5]
            h_6 = value[6]
            h_7 = value[7]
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

