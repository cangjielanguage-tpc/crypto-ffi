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
    let d: CPointer<UInt64> = CPointer<UInt64>()
    let top: Int32 = 0
    let dmax: Int32 = 0
    let neg: Int32 = 0
    let flags: Int32 = 0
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

foreign func BN_rand(rnd: CPointer<BIGNUM>, bits: Int32, top: Int32, bottom: Int32): Int32

foreign func BN_rand_range(rnd: CPointer<BIGNUM>, range: CPointer<BIGNUM>): Int32

foreign func BN_bn2dec(a: CPointer<BIGNUM>): CString

foreign func BN_is_odd(a: CPointer<BIGNUM>): Int32

foreign func BN_add(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32

foreign func BN_sub(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32

foreign func BN_add_word(a: CPointer<BIGNUM>, w: UInt64): Int32

foreign func BN_sub_word(a: CPointer<BIGNUM>, w: UInt64): Int32

foreign func BN_mul_word(a: CPointer<BIGNUM>, w: UInt64): Int32

foreign func BN_div_word(a: CPointer<BIGNUM>, w: UInt64): UInt64

foreign func BN_mod_word(a: CPointer<BIGNUM>, w: UInt64): UInt64

foreign func BN_pseudo_rand(rnd: CPointer<BIGNUM>, bits: Int32, top: Int32, bottom: Int32): Int32

foreign func BN_pseudo_rand_range(rnd: CPointer<BIGNUM>, range: CPointer<BIGNUM>): Int32

foreign func BN_bn2bin(a: CPointer<BIGNUM>, to: CString): Int32

foreign func BN_bin2bn(s: CString, len: Int32, ret: CPointer<BIGNUM>): CPointer<BIGNUM>

foreign func BN_bn2hex(a: CPointer<BIGNUM>): CString

foreign func BN_hex2bn(a: CPointer<CPointer<BIGNUM>>, str: CString): Int32

foreign func BN_dec2bn(a: CPointer<CPointer<BIGNUM>>, str: CString): Int32

foreign func BN_set_bit(a: CPointer<BIGNUM>, n: Int32): Int32

foreign func BN_clear_bit(a: CPointer<BIGNUM>, n: Int32): Int32

foreign func BN_is_bit_set(a: CPointer<BIGNUM>, n: Int32): Int32

foreign func BN_mask_bits(a: CPointer<BIGNUM>, n: Int32): Int32

foreign func BN_lshift1(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>): Int32

foreign func BN_rshift1(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>): Int32

foreign func BN_lshift(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, n: Int32): Int32

foreign func BN_rshift(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, n: Int32): Int32

foreign func malloc(size: UIntNative): CPointer<Unit>

foreign func free(p: CPointer<CPointer<BIGNUM>>): Unit
