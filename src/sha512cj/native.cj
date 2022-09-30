/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */
package sha512cj
from cryptocj import sha384cj.*
from std import io.*
from std import ffi.c.*

foreign func SHA512_Init(c: CPointer<SHA512_CTX>): Int32

foreign func SHA512_Update(c: CPointer<SHA512_CTX>, data: CPointer<UInt8>, len: Int32): Int32

foreign func SHA512_Final(md: CPointer<UInt8>, c: CPointer<SHA512_CTX>): Int32

foreign func SHA512(d: CString, n: Int32, md: CPointer<UInt8>): CString

foreign func malloc(size: UIntNative): CPointer<Unit>

public func cjSha512Update(c: SHA512CTX, data: Array<UInt8>, len: Int32): Int32 {    
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    let ret = unsafe { SHA512_Update(c.ptr, p.pointer, len) }
    unsafe { releaseArrayRawData(p) }

    return ret
}

public func cjSha512Final(md: Array<UInt8>, c: SHA512CTX): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { SHA512_Final(p1.pointer, c.ptr) }
    return ret
}

public func cjSha512(d: String, n: Int32, md: Array<UInt8>): String {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { SHA512(CString(d), n, p.pointer).toString() }
    return ret
}

