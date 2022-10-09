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

public func cjSha256Update(c: SHA256CTX, data: Array<UInt8>, len: Int32): Unit {    
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    let ret = unsafe { SHA256_Update(c.ptr, p.pointer, len) }
    if(ret != 1) {
        throw CryptoException("Update error")
    }
    unsafe { releaseArrayRawData(p) }
}

public func cjSha256Final(md: Array<UInt8>, c: SHA256CTX): Unit {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { SHA256_Final(p.pointer, c.ptr) }
    if(ret != 1) {
        throw CryptoException("Final error")
    }
    unsafe { releaseArrayRawData(p) }
}

public func cjSha256(d: String, n: Int32, md: Array<UInt8>): Unit {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    unsafe { SHA256(CString(d), n, p.pointer).toString() }
    unsafe { releaseArrayRawData(p) }
}

