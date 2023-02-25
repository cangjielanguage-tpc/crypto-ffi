/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */

package dhcj
from std import collection.*

foreign func DH_new_c(): UInt64
foreign func DH_size_c(dh: UInt64): Int32
foreign func  DH_free_c(dh: UInt64): Unit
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
