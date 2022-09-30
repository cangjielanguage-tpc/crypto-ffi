/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */
package sha256cj
from cryptocj import sha224cj.*
from std import io.*
from std import ffi.c.*

foreign func SHA256_Init(c: CPointer<SHA256_CTX>): Int32

foreign func SHA256_Update(c: CPointer<SHA256_CTX>, data: CPointer<UInt8>, len: Int32): Int32

foreign func SHA256_Final(md: CPointer<UInt8>, c: CPointer<SHA256_CTX>): Int32

foreign func SHA256(d: CString, n: Int32, md: CPointer<UInt8>): CString

foreign func malloc(size: UIntNative): CPointer<Unit>

public func cjSha256Update(c: SHA256CTX, data: Array<UInt8>, len: Int32): Int32 {    
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    let ret = unsafe { SHA256_Update(c.ptr, p.pointer, len) }
    unsafe { releaseArrayRawData(p) }

    return ret
}

public func cjSha256Final(md: Array<UInt8>, c: SHA256CTX): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { SHA256_Final(p1.pointer, c.ptr) }
    return ret
}

public func cjSha256(d: String, n: Int32, md: Array<UInt8>): String {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { SHA256(CString(d), n, p.pointer).toString() }
    return ret
}

