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


    public prop var data: Array<UInt32> {
        get() {
            [sha_data_0, sha_data_1, sha_data_2, sha_data_3, sha_data_4, sha_data_5, sha_data_6, sha_data_7, sha_data_8, 
            sha_data_9, sha_data_10, sha_data_11, sha_data_12, sha_data_13, sha_data_14, sha_data_15]
        }
        set(value) {
            if (value.size < 16) {
                println("value.size = ${value.size}")
                return
            }
            sha_data_0 = value[0]
            sha_data_1 = value[1]
            sha_data_2 = value[2]
            sha_data_3 = value[3]
            sha_data_4 = value[4]
            sha_data_5 = value[5]
            sha_data_6 = value[6]
            sha_data_7 = value[7]
            sha_data_8 = value[8]
            sha_data_9 = value[9] 
            sha_data_10 = value[10] 
            sha_data_11 = value[11] 
            sha_data_12 = value[12] 
            sha_data_13 = value[13] 
            sha_data_14 = value[14] 
            sha_data_15 = value[15]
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

