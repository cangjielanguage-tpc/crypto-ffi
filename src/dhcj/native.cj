/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */

package dhcj
from cryptocj import utils.*
from cryptocj import bignumcj.*
from std import io.*
from std import collection.*

foreign func DH_new_c(): UInt64
foreign func DH_size_c(dh: UInt64): Int32
foreign func DH_generate_parameters_ex_c(dh: UInt64, prime_len: Int32, generator: Int32): Int32
foreign func DH_check_c(dh: UInt64, codes: Int32): Int32
foreign func DH_generate_key_c(dh: UInt64): Int32
foreign func DH_check_pub_key_c(dh: UInt64, pub_key: CPointer<BIGNUM>, codes: Int32): Int32
foreign func DH_compute_key_c(key: CPointer<UInt8>, pub_key: CPointer<BIGNUM>, dh: UInt64): Int32
foreign func DH_compute_key_padded_c(key: CPointer<UInt8>, pub_key: CPointer<BIGNUM>, dh: UInt64): Int32
foreign func DHparams_print_c(x: UInt64): Int32
foreign func DH_get0_p_c(dh: UInt64): CPointer<BIGNUM>
foreign func DH_get0_q_c(dh: UInt64): CPointer<BIGNUM>
foreign func DH_get0_g_c(dh: UInt64): CPointer<BIGNUM>
foreign func DH_get0_priv_key_c(dh: UInt64): CPointer<BIGNUM>
foreign func DH_get0_pub_key_c(dh: UInt64): CPointer<BIGNUM>
foreign func DH_set0_pqg_c(dh: UInt64, p: CPointer<BIGNUM>, q: CPointer<BIGNUM>, g: CPointer<BIGNUM>): Int32
foreign func DH_set0_key_c(dh: UInt64, pub_key: CPointer<BIGNUM>, priv_key: CPointer<BIGNUM>): Int32
foreign func PEM_write_bio_DHparams_c(params_fn: CString, fn_type: CString, x: UInt64): Int32
foreign func PEM_read_bio_DHparams_c(params_fn: CString, fn_type: CString): UInt64

public func cjDhComputekeyc(key: Array<UInt8>, pub_key: CPointer<BIGNUM>, dh: UInt64): (Int32, Array<UInt8>) {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(key) } 
    var ret = unsafe { DH_compute_key_c(p.pointer, pub_key, dh) }
    let len: Int64 = Int64(ret)
    if(len == -1) {
        throw CryptoException("Failed to generate shared key")
    }
    var shareKey: Array<UInt8> = p.array.slice(0, len)
    unsafe { 
        releaseArrayRawData(p)
    }
    return (ret, shareKey)
}

public func cjDhComputekeyPaddedc(key: Array<UInt8>, pub_key: CPointer<BIGNUM>, dh: UInt64): (Int32, Array<UInt8>) {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(key) } 
    var ret = unsafe { DH_compute_key_padded_c(p.pointer, pub_key, dh) }
    let len: Int64 = Int64(ret)
    var shareKey: Array<UInt8> = p.array.slice(0, len)
    unsafe { 
        releaseArrayRawData(p)
    }
    return (ret, shareKey)
}