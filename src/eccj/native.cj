/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */

package eccj
from cryptocj import utils.*
from cryptocj import bignumcj.*
from std import io.*
from std import collection.*

foreign func EC_KEY_new_c(): UInt64
foreign func EC_POINT_c(): UInt64
foreign func EC_GROUP_c(): UInt64
foreign func EC_GROUP_new_by_curve_name_c(nid: Int32): UInt64
foreign func EC_KEY_set_group_c(key: UInt64, group: UInt64): Int32
foreign func EC_KEY_generate_key_c(key: UInt64): Int32
foreign func EC_KEY_check_key_c(key: UInt64): Int32
foreign func ECDSA_size_c(eckey: UInt64): Int32
foreign func sign_malloc_c(size: Int32): CString
foreign func ECDSA_sign_c(`type`: Int32, dgst: CPointer<UInt8>, sig: CString, siglen: CPointer<UInt32>, eckey: UInt64): Int32
foreign func ECDSA_verify_c(`type`: Int32, dgst: CPointer<UInt8>, sig: CString, siglen: Int32, eckey: UInt64): Int32
foreign func EC_KEY_get0_public_key_c(key: UInt64): UInt64
foreign func ECDH_compute_key_c(out: CString, outlen: Int32, pub_key: UInt64, ecdh: UInt64): Int32
foreign func EC_KEY_free_c(key: UInt64): Unit
foreign func EC_KEY_get0_private_key_c(key: UInt64): CPointer<BIGNUM>
foreign func ECParameters_print_c(key: UInt64): Int32
foreign func EC_KEY_print_c(key: UInt64): Int32
foreign func EC_KEY_set_private_key_c(key: UInt64, prv: CPointer<BIGNUM>): Int32
foreign func EC_KEY_set_public_key_c(key: UInt64, pub: UInt64): Int32
foreign func PEM_write_bio_EC_PUBKEY_c(pub_key_fn: CString, ecKey: UInt64): Int32
foreign func PEM_write_bio_ECPrivateKey_c(pri_key_fn: CString, ecKey: UInt64): Int32
foreign func PEM_write_bio_ECParams_c(para_key_fn: CString, ecGroup: UInt64): Int32
foreign func PEM_read_bio_ECPrivateKey_c(pri_key_fn: CString): UInt64
foreign func PEM_read_bio_EC_PUBKEY_c(pub_key_fn: CString): UInt64
foreign func PEM_read_bio_ECPKParameters_c(para_key_fn: CString): UInt64
foreign func EC_KEY_new_by_curve_name_c(nid: Int32): UInt64
foreign func EC_KEY_get0_group_c(key: UInt64): UInt64
foreign func malloc(size: UIntNative): CPointer<Unit>

public func ecdsaSignC(types: Int32, dgst: Array<UInt8>, sig: CString, siglen: UInt32, eckey: UInt64):  (Int32, CString, UInt32) {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(dgst) }   
    let ptr = unsafe { malloc(4) }
    let p2 = unsafe {CPointer<UInt32>(ptr)}
    unsafe { p2.write(UInt32(siglen))}
    var ret = unsafe { ECDSA_sign_c(types, p1.pointer, sig, p2, eckey) }
    var len = unsafe {p2.read()}
    unsafe { 
        releaseArrayRawData(p1)
    }
    return (ret, sig, len)
}

public func ecdsaVerifyC(types: Int32, dgst: Array<UInt8>, sig: CString, siglen: Int32, eckey: UInt64): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(dgst) }
    var ret = unsafe { ECDSA_verify_c(types, p1.pointer, sig, siglen, eckey) }
    unsafe { releaseArrayRawData(p1) }
    return ret
}

public func ecdhComputeKeyC(out: CString, outlen: Int32, pub_key: UInt64, ecdh: UInt64): (Int32, Array<UInt8>) {
    var ret = unsafe { ECDH_compute_key_c(out, outlen, pub_key, ecdh) }
    let len: Int64 = Int64(outlen)
    var shareKey: ArrayList<UInt8> = ArrayList<UInt8>(len)
    for(i in 0..Int64(ret)) {
        let num = unsafe { out.getChars().read(i)}
        shareKey.append(num)
    }
    return (ret, shareKey.toArray())
}