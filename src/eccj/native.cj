/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */

package eccj
from std import collection.*

foreign func EC_KEY_new_c(): UInt64
foreign func EC_POINT_new_c(group: UInt64): UInt64
foreign func EC_GROUP_new_c(): UInt64
foreign func EC_GROUP_new_by_curve_name_c(nid: Int32): UInt64
foreign func EC_KEY_set_group_c(key: UInt64, group: UInt64): Int32
foreign func EC_KEY_generate_key_c(key: UInt64): Int32
foreign func EC_KEY_check_key_c(key: UInt64): Int32
foreign func ECDSA_size_c(eckey: UInt64): Int32
foreign func ECDSA_sign_c(`type`: Int32, dgst: CPointer<UInt8>, sig: CPointer<UInt8>, siglen: CPointer<UInt32>, eckey: UInt64): Int32
foreign func ECDSA_verify_c(`type`: Int32, dgst: CPointer<UInt8>, sig: CPointer<UInt8>, siglen: Int32, eckey: UInt64): Int32
foreign func EC_KEY_get0_public_key_c(key: UInt64): UInt64
foreign func ECDH_compute_key_c(out: CPointer<UInt8>, outlen: Int32, pub_key: UInt64, ecdh: UInt64): Int32
foreign func EC_KEY_free_c(key: UInt64): Unit
foreign func EC_POINT_free_c(point: UInt64): Unit
foreign func EC_GROUP_free_c(group: UInt64): Unit
foreign func EC_KEY_get0_private_key_c(key: UInt64): CPointer<BIGNUM>
foreign func ECParameters_print_c(key: UInt64): Int32
foreign func EC_KEY_print_c(key: UInt64): Int32
foreign func PEM_write_bio_EC_PUBKEY_c(pub_key_fn: CString, ecKey: UInt64): Int32
foreign func PEM_write_bio_ECPrivateKey_c(pri_key_fn: CString, ecKey: UInt64): Int32
foreign func PEM_write_bio_ECParams_c(para_key_fn: CString, ecGroup: UInt64): Int32
foreign func PEM_read_bio_ECPrivateKey_c(pri_key_fn: CString): UInt64
foreign func PEM_read_bio_EC_PUBKEY_c(pub_key_fn: CString): UInt64
foreign func PEM_read_bio_ECPKParameters_c(para_key_fn: CString): UInt64
foreign func EC_KEY_new_by_curve_name_c(nid: Int32): UInt64
foreign func EC_KEY_get0_group_c(key: UInt64): UInt64
foreign func malloc(size: UIntNative): CPointer<Unit>