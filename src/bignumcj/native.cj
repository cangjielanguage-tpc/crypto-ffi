/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */

package bignumcj
from cryptocj import utils.*
from std import io.*
from std import ffi.c.*

@c
public struct BIGNUM {
    var d: CPointer<UInt64> = CPointer<UInt64>()
    var top: Int32 = 0
    var dmax: Int32 = 0
    var neg: Int32 = 0
    var flags: Int32 = 0
} 

foreign func BN_new(): CPointer<BIGNUM>

foreign func BN_clear(a: CPointer<BIGNUM>): Unit

foreign func BN_free(a: CPointer<BIGNUM>): Unit

foreign func BN_clear_free(a: CPointer<BIGNUM>): Unit

foreign func BN_copy(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): CPointer<BIGNUM>

foreign func BN_dup(a: CPointer<BIGNUM>): CPointer<BIGNUM>

foreign func BN_swap(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Unit

foreign func BN_num_bits(a: CPointer<BIGNUM>): Int32

foreign func BN_num_bits_word(w: UInt64): Int32

foreign func BN_value_one(): CPointer<BIGNUM>

foreign func BN_set_word(a: CPointer<BIGNUM>, w: UInt64): Int32

foreign func BN_get_word(a: CPointer<BIGNUM>): UInt64

foreign func BN_cmp(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32

foreign func BN_ucmp(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32

foreign func BN_is_zero(a: CPointer<BIGNUM>): Int32

foreign func BN_is_one(a: CPointer<BIGNUM>): Int32

foreign func BN_is_word(a: CPointer<BIGNUM>, w: UInt64): Int32

foreign func BN_add(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32

foreign func BN_rand(rnd: CPointer<BIGNUM>, bits: Int32, top: Int32, bottom: Int32): Int32

foreign func BN_rand_range(rnd: CPointer<BIGNUM>, range: CPointer<BIGNUM>): Int32

foreign func BN_bn2dec(a: CPointer<BIGNUM>): CString
