/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */
package sha1cj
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
    var num: UInt32 = 0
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
}

foreign func SHA1_Init(c: CPointer<SHA_CTX>): Int32

foreign func SHA1_Update(c: CPointer<SHA_CTX>, data: CPointer<UInt8>, len: Int32): Int32

foreign func SHA1_Final(md: CPointer<UInt8>, c: CPointer<SHA_CTX>): Int32

foreign func SHA1(d: CString, n: Int32, md: CPointer<UInt8>): CString

foreign func malloc(size: UIntNative): CPointer<Unit>

foreign func free(p: CPointer<Int32>): Unit

public func cjSha1Update(c: SHACTX, data: Array<UInt8>, len: Int32): Int32 {    
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    let ret = unsafe { SHA1_Update(c.ptr, p.pointer, len) }
    unsafe { releaseArrayRawData(p) }

    return ret
}

public func cjSha1Final(md: Array<UInt8>, c: SHACTX): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { SHA1_Final(p1.pointer, c.ptr) }
    return ret
}

public func cjSha1(d: String, n: Int32, md: Array<UInt8>): String {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { SHA1(CString(d), n, p.pointer).toString() }
    return ret
}

