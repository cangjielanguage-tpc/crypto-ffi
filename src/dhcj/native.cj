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
foreign func DH_compute_key_c(key: CString, pub_key: CPointer<BIGNUM>, dh: UInt64): Int32
foreign func DH_compute_key_padded_c(key: CString, pub_key: CPointer<BIGNUM>, dh: UInt64): Int32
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
foreign func sharekey_calloc_c(dh: UInt64): CString

public func cjDhComputekeyc(key: CString, pub_key: CPointer<BIGNUM>, dh: UInt64): (Int32, Array<UInt8>) {
    var ret = unsafe { DH_compute_key_c(key, pub_key, dh) }
    let len: Int64 = key.size()
    var shareKey: ArrayList<UInt8> = ArrayList<UInt8>(len)
    for(i in 0..len) {
        let num = unsafe { key.getChars().read(i)}
        shareKey.append(num)
    }
    return (ret, shareKey.toArray())
}

public func cjDhComputekeyPaddedc(key: CString, pub_key: CPointer<BIGNUM>, dh: UInt64): (Int32, Array<UInt8>) {
    var ret = unsafe { DH_compute_key_padded_c(key, pub_key, dh) }
    let lenp: Int64 = key.size()
    var shareKey: ArrayList<UInt8> = ArrayList<UInt8>(lenp)
    for(i in 0..lenp) {
        let num = unsafe { key.getChars().read(i)}
        shareKey.append(num)
    }
    return (ret, shareKey.toArray())
}