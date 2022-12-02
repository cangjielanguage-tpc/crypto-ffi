/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */
package rsacj
from cryptocj import bignumcj.*
from std import io.*
from std import ffi.c.*

foreign func malloc(size: UIntNative): CPointer<Unit>
foreign func free(p: CPointer<Unit>): Unit


foreign func RSA_new_c(): UInt64

foreign func RSA_free_c(rsa: UInt64): Unit

foreign func RSA_size_c(rsa: UInt64): Int32

foreign func RSA_generate_key_ex_c(rsa: UInt64, bits: Int32/* , e_value: UInt64, cb: UInt64 */): Int32

foreign func RSA_check_key_c(key: UInt64): Int32

foreign func RSA_public_encrypt_c(flen: Int32, inside: CPointer<UInt8>, outside: CPointer<UInt8>, rsa: UInt64, padding: Int32): Int32

foreign func RSA_private_encrypt_c(flen: Int32, inside: CPointer<UInt8>, outside: CPointer<UInt8>, rsa: UInt64, padding: Int32): Int32

foreign func RSA_private_decrypt_c(flen: Int32, inside: CPointer<UInt8>, outside: CPointer<UInt8>, rsa: UInt64, padding: Int32): Int32

foreign func RSA_public_decrypt_c(flen: Int32, inside: CPointer<UInt8>, outside: CPointer<UInt8>, rsa: UInt64, padding: Int32): Int32

foreign func RSA_sign_c(types: Int32, m: CPointer<UInt8>, m_len: UInt32, sigret: CPointer<UInt8>, 
                        siglen: CPointer<UInt32>, rsa: UInt64): Int32

foreign func RSA_verify_c(types: Int32, m: CPointer<UInt8>, m_len: UInt32, sigbuf: CPointer<UInt8>,
                        siglen: UInt32, rsa: UInt64): Int32

foreign func PEM_write_bio_RSA_PUBKEY_c(pub_key_fn: CString, p_rsa: UInt64, print: Bool, format: Int32): Int32

foreign func PEM_write_bio_RSAPrivateKey_c(pub_key_fn: CString, p_rsa: UInt64, print: Bool): Int32

foreign func PEM_read_bio_RSA_PUBKEY_c(pub_key_fn: CString, print: Bool, format: Int32): UInt64

foreign func PEM_read_bio_RSAPrivateKey_c(pri_key_fn: CString, print: Bool): UInt64
                        