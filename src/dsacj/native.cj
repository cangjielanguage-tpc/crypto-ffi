/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */

package dsacj
from cryptocj import utils.*
from std import io.*
from std import collection.*

foreign func DSA_new_c(): UInt64

foreign func DSA_free_c(r: UInt64): Unit

foreign func DSA_generate_parameters_ex_c(dsa: UInt64, bits: Int32): Int32

foreign func DSA_generate_key_c(dsa: UInt64): Int32

foreign func DSA_sign_c(`type`: Int32, dgst: CPointer<UInt8>, sig: CPointer<UInt8>, siglen: CPointer<UInt32>, dsa: UInt64): Int32

foreign func DSA_verify_c(`type`: Int32, dgst: CPointer<UInt8>, dgst_len: Int32, sigbuf: CPointer<UInt8>, siglen: Int32, dsa: UInt64): Int32

foreign func DSA_do_sign_c(dgst: CPointer<UInt8>, dlen: Int32, pri_key_fn: CString, print: Bool): UInt64

foreign func DSA_size_c(dsa: UInt64): Int32

foreign func DSA_print_fp_c(dsa: UInt64): Int32

foreign func DSA_do_verify_c(dgst: CPointer<UInt8>, dgst_len: Int32, sig: UInt64, pub_key_fn: CString, print: Bool): Int32

foreign func PEM_write_bio_DSAPublicKey_c(pub_key_fn: CString, p_dsa: UInt64, print: Bool): Int32

foreign func PEM_write_bio_DSAPrivateKey_c(pub_key_fn: CString, p_dsa: UInt64, print: Bool): Int32

foreign func PEM_write_bio_DSAparams_c(pub_key_fn: CString, p_dsa: UInt64, print: Bool): Int32

foreign func PEM_read_bio_DSAPrivateKey_c(pri_key_fn: CString, print: Bool): UInt64

foreign func PEM_read_bio_DSA_PUBKEY_c(pub_key_fn: CString, print: Bool): UInt64

foreign func malloc(size: UIntNative) : CPointer<Unit>

public func cjDsaSign(types: Int32, dgst: Array<UInt8>, sig: Array<UInt8>, siglen: UInt32, dsa: UInt64): (Int32, Array<UInt8>, UInt32) {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(dgst) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(sig) }

    let ptr = unsafe { malloc(4) }
    let p3 = unsafe {CPointer<UInt32>(ptr)}

    unsafe { p3.write(siglen)}

    var ret = unsafe { DSA_sign_c(types, p1.pointer, p2.pointer, p3, dsa) }
    var arr: ArrayList<UInt8> = ArrayList<UInt8>()
    for(i in 0..dsa) {
        var m = unsafe { p2.pointer.read(Int64(i)) }
        if( m == 0) {
            break
        }
        arr.append(m)
    }
    var a = unsafe {p3.read()}
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    return (ret, arr.toArray(), a)
}

public func cjDsaVerify(types: Int32, dgst: Array<UInt8>, dgst_len: Int32, sigbuf: Array<UInt8>, siglen: Int32, dsa: UInt64): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(dgst) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(sigbuf) }
    var ret = unsafe { DSA_verify_c(types, p1.pointer, dgst_len,  p2.pointer, siglen, dsa) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    return ret
}

public func cjDsaDoSign(dgst: Array<UInt8>, dlen: Int32, pri_key_fn: String, isPrint: Bool): UInt64 {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(dgst) }
    var ret = unsafe { DSA_do_sign_c(p.pointer, dlen, CString(pri_key_fn), isPrint) }
    unsafe { releaseArrayRawData(p) }
    return ret
}

public func cjDsaDoVerify(dgst: Array<UInt8>, dgst_len: Int32, sig: UInt64, pub_key_fn: String, isPrint: Bool): Int32 {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(dgst) }
    var ret = unsafe { DSA_do_verify_c(p.pointer, dgst_len, sig, CString(pub_key_fn), isPrint) }
    unsafe { releaseArrayRawData(p) }
    return ret
}