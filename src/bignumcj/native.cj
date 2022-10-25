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

foreign func BN_set_word(a: CPointer<BIGNUM>, w: UInt64): Int32

foreign func BN_add(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32

foreign func BN_get_word(a: CPointer<BIGNUM>): UInt64

foreign func BN_free(a: CPointer<BIGNUM>): Unit

foreign func BN_rand(rnd: CPointer<BIGNUM>, bits: Int32, top: Int32, bottom: Int32): Int32

foreign func BN_rand_range(rnd: CPointer<BIGNUM>, range: CPointer<BIGNUM>): Int32

foreign func BN_cmp(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32

foreign func BN_bn2dec(a: CPointer<BIGNUM>): CString

public func cjBnNew(): CPointer<BIGNUM> {  
    return unsafe { BN_new() }
}

public func cjBnSetWord(a: CPointer<BIGNUM>, w: UInt64): Unit { 
    let res = unsafe { BN_set_word(a, w) }
    if(res != 1) {
        throw CryptoException("Set word of bignum failed!")
    }
}

public func cjBnAdd(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Unit {  
    let res = unsafe { BN_add(r, a, b) }
    if(res != 1) {
        throw CryptoException("Sum of bignum failed!")
    }
}

public func cjBnGetWord(a: CPointer<BIGNUM>): UInt64 {  
    return unsafe { BN_get_word(a) }
}

public func cjBnFree(a: CPointer<BIGNUM>): Unit {    
    return unsafe { BN_free(a) }
}

public func cjBnRand(rnd: CPointer<BIGNUM>, bits: Int32, top: Int32, bottom: Int32): Unit {  
    let res = unsafe { BN_rand(rnd, bits, top, bottom) }
    if(res != 1) {
        throw CryptoException("Rand of bignum failed!")
    }
}

public func cjBnRandRange(rnd: CPointer<BIGNUM>, range: CPointer<BIGNUM>): Unit {    
    let res = unsafe { BN_rand_range(rnd, range) }
    if(res != 1) {
        throw CryptoException("Rand range of bignum failed!")
    }
}

public func cjBnCmp(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32 {   
    return unsafe { BN_cmp(a, b) }
}

public func cjBnBn2dec(a: CPointer<BIGNUM>): String {   
    return unsafe { BN_bn2dec(a).toString() }
}