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
    return cjBnNew()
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
    return cjBnSetWord(a, w)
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
    return unsafe { cjBnAdd(r, a, b) }
}

/*
 * Extract integers from large numbers
 * 
 * @params a: CPointer<BIGNUM> - large numbers
 *
 * @return UInt64 - result
 */
public func bnGetWord(a: CPointer<BIGNUM>): UInt64 {    
    return unsafe { cjBnGetWord(a) }
}

/*
 * Release large objects. Each created large object needs to be released
 * 
 * @params a: CPointer<BIGNUM> - large numbers
 *
 * @return Unit
 */
public func bnFree(a: CPointer<BIGNUM>): Unit {    
    return unsafe { cjBnFree(a) }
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
    return cjBnRand(rnd, bits, top, bottom)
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
    return cjBnRandRange(rnd, range)
}

/*
 * Compare two large numbers
 * 
 * @params a: CPointer<BIGNUM> - large numbers
 * @params b: CPointer<BIGNUM> - large numbers
 *
 * @return Bool - true/false
 */
public func bnCmp(a: CPointer<BIGNUM>, b: CPointer<BIGNUM>): Bool {
    let res = cjBnCmp(a, b)
    if(res != 0) {
        return false
    }
    return true
}

/*
 * Extract a decimal string from a large number.
 * 
 * @params a: CPointer<BIGNUM> - large number
 *
 * @return String
 */
public func bnBn2dec(a: CPointer<BIGNUM>): String {   
    return cjBnBn2dec(a)
}