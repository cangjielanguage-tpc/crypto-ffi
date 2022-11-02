/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is bignum.
 */
package bignumcj

from cryptocj import utils.*
from std import io.*

/*
 * Create an empty large number object.
 *
 * return CPointer<BIGNUM>
 */
public func bnNew(): CPointer<BIGNUM> {    
    return unsafe { BN_new() }
}

/*
 * Assign all items in a to 0, but the memory is not released.
 *
 * params a: CPointer<BIGNUM> 
 */
public func bnClear(a: CPointer<BIGNUM>): Unit {
    unsafe { BN_clear(a) }
}

/*
 * Release large objects. Each created large object needs to be released
 * 
 * @params a: CPointer<BIGNUM> - large numbers
 *
 * @return Unit
 */
public func bnFree(a: CPointer<BIGNUM>): Unit {    
    unsafe { BN_free(a) }
}

/*
 * Equivalent to BN_ Free and BN_ Clear synthesis. Either assign a value of 0 or release space.
 * 
 * @params a: CPointer<BIGNUM> - large numbers
 *
 * @return Unit
 */
public func bnClearFree(a: CPointer<BIGNUM>): Unit {
    unsafe { BN_clear_free(a) }
}

/*
 * Copy b to a, return a if correct.
 * 
 * @params a: CPointer<BIGNUM> - large numbers
 * @params b: CPointer<BIGNUM> - large numbers
 *
 * @return CPointer<BIGNUM> - success a , error null
 */
public func bnCopy(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): CPointer<BIGNUM> {
    return unsafe { BN_copy(a, b)}
}

/*
 * Create a new BIGNUM structure, copy a to the new structure.
 * 
 * @params a: CPointer<BIGNUM> - large numbers
 *
 * @return CPointer<BIGNUM>
 */
public func bnDup(a: CPointer<BIGNUM>): CPointer<BIGNUM> {
    return unsafe { BN_dup(a) }
}

/*
 * Exchange a, b.
 * 
 * @params a: CPointer<BIGNUM> - large numbers
 * @params b: CPointer<BIGNUM> - large numbers
 *
 * @return Unit
 */
public func bnSwap(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Unit {
    unsafe { BN_swap(a, b) }
}

/*
 * Returns the number of bits occupied by a.
 * 
 * @params a: CPointer<BIGNUM> - large numbers
 *
 * @return Int32
 */
public func bnNumBits(a: CPointer<BIGNUM>): Int32 {
    return unsafe { BN_num_bits(a) }
}

/*
 * It returns the number of significant bits, for example, 0x00000111 is 9.
 * 
 * @params a: UInt64
 *
 * @return Int32
 */
public func bnNumBitsWord(a: UInt64): Int32 {
    return unsafe { BN_num_bits_word(a) }
}

/*
 * Returns a large number of 1.
 * 
 *
 * @return CPointer<BIGNUM>
 */
public func bnValueOne(): CPointer<BIGNUM> {
    return unsafe { BN_value_one() }
}

/*
 * Set Integer to Large Object
 * 
 * @params a: CPointer<BIGNUM> - Large Object
 * @params w: UInt64 - UInt64
 *
 * @return Unit
 */
public func bnSetWord(a: CPointer<BIGNUM>, w: UInt64): Unit {    
    unsafe { BN_set_word(a, w) }
}

/*
 * Extract integers from large numbers
 * 
 * @params a: CPointer<BIGNUM> - large numbers
 *
 * @return UInt64 - result
 */
public func bnGetWord(a: CPointer<BIGNUM>): UInt64 {    
    return unsafe { BN_get_word(a) }
}

/*
 * Compare two large numbers
 * 
 * @params a: CPointer<BIGNUM> - large numbers
 * @params b: CPointer<BIGNUM> - large numbers
 *
 * @return Int32 - a < b return -1 
 *                 a == b return 0 
 *                 a > b return 1
 */
public func bnCmp(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32 {
    return unsafe { BN_cmp(a, b) }
}

/*
 * Judge whether the absolute values of a and b are equal
 * 
 * @params a: CPointer<BIGNUM> - large numbers
 * @params b: CPointer<BIGNUM> - large numbers
 *
 * @return Int32 - |a| < |b| return -1 
 *                 |a| == |b| return 0 
 *                 |a| > |b| return 1
 */
public func bnUcmp(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Int32 {
    return unsafe { BN_ucmp(a, b) }
}

/*
 * Judge whether a is 0
 * 
 * @params a: CPointer<BIGNUM> - large numbers
 *
 * @return Bool
 */
public func bnIsZero(a: CPointer<BIGNUM>): Bool {
    let res = unsafe { BN_is_zero(a) }
    if(res == 1) {
       return true
    }
    return false
}

/*
 * Judge whether a is 1
 * 
 * @params a: CPointer<BIGNUM> - large numbers
 *
 * @return Bool
 */
public func bnIsOne(a: CPointer<BIGNUM>): Bool {
    let res = unsafe { BN_is_one(a) }
    if(res == 1) {
       return true
    }
    return false
}

/*
 * Judge whether a is the value w
 * 
 * @params a: CPointer<BIGNUM> - large numbers
 * @params w: UInt64
 *
 * @return Bool
 */
public func bnIsWord(a: CPointer<BIGNUM>, w: UInt64): Bool {
    let res = unsafe { BN_is_word(a, w) }
    if(res == 1) {
       return true
    }
    return false
}

/*
 * Perform integer addition on large numbers
 * 
 * @params r: CPointer<BIGNUM>  - and
 * @params a: CPointer<BIGNUM> - Addend
 * @params b: CPointer<BIGNUM> - Addend
 *
 * @return Unit
 */
public func bnAdd(r: CPointer<BIGNUM>, a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Unit {    
    unsafe { BN_add(r, a, b) }
}

/*
 * Generating strong random large numbers for finger positioning
 * 
 * @params rnd: CPointer<BIGNUM> - Random large number
 * @params bits: Int32 - Specify the number of digits ( > 0 )
 * @params top: Int32 - 
 *      BN_RAND_TOP_ANY = -1  Head position random 
 *      BN_RAND_TOP_ONE  = 0  One head position 
 *      BN_RAND_TOP_TWO  = 1  Two head positions
 * @params bottom: Int32 - 
 *      BN_RAND_BOTTOM_ANY = 0 Random tail position
 *      BN_RAND_BOTTOM_ODD  = 1 Tail position 1, representing odd number
 *
 * @return Unit
 */
public func bnRand(rnd: CPointer<BIGNUM>, bits: Int32, top: Int32, bottom: Int32): Unit {
    if(bits < 0 || (bits == 1 && top > 0)) {
        throw CryptoException("Rand of bignum failed!")  
    }
    unsafe { BN_rand(rnd, bits, top, bottom) }
}

/*
 * Generate large number of 0~range range
 * 
 * @params rnd: CPointer<BIGNUM> - Generated random large number
 * @params range: CPointer<BIGNUM> - Range( 0 ~ range)
 *
 * @return Unit
 */
public func bnRandRange(rnd: CPointer<BIGNUM>, range: CPointer<BIGNUM>): Unit {
    unsafe { BN_rand_range(rnd, range) }
}

/*
 * Extract a decimal string from a large number.
 * 
 * @params a: CPointer<BIGNUM> - large number
 *
 * @return String
 */
public func bnBn2dec(a: CPointer<BIGNUM>): String {   
    return unsafe { BN_bn2dec(a).toString() }
}
