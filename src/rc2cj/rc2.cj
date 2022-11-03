/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * this file is rc2.
 */

package rc2cj
from cryptocj import utils.*

public let RC2_ENCRYPT: Int32 = 1
public let RC2_DECRYPT: Int32 = 0
public let RC2_BLOCK: Int32 = 8
public let RC2_KEY_LENGTH: Int32 = 16

/**
 * The class is RC2KEY
 * @author guo_tingtingtekla
 * @since 0.32.5
 */
public class RC2KEY {
    let rc2ptr: CPointer<RC2_KEY>

    /**
     * The Function is init RC2KEY
     *
     * @since 0.32.5
     */
    public init() {
        /*
         * struct RC2_KEY: 
         * UInt32: 4 * 64 = 256
         * plus: 256
         */
        var ptr = unsafe { malloc(256) }
        var p = CPointer<RC2_KEY>(ptr)
        this.rc2ptr = p
    }
}

var setKeyFlag: Int32 = 0

/**
 * Set Key
 *
 * @param key - RC2KEY
 * @param data - key value
 * @param bits - Number of bits of key data used
 *
 * @return Unit
 * @since 0.32.5
 */
public func rc2SetKey(key: RC2KEY, data: Array<UInt8>, bits: Int32): Unit {
    setKeyFlag = 1
    if(data.size <= 0) {
        throw CryptoException("The key cannot be empty.")
    }
    cjRc2SetKey(key, Int32(data.size), data, bits)
}

/**
 * Encryption and decryption
 *
 * @param inside - input data
 * @param out - output buffer, length of an encrypted block: 8
 * @param key - RC2KEY
 * @param enc - RC2_ENCRYPT / RC2_DECRYPT
 *
 * @return Type of Unit
 * @since 0.32.5
 */
public func rc2EcbEncrypt(inside: Array<UInt8>, out: Array<UInt8>, key: RC2KEY, enc: Int32): Unit {
    if(inside.size <= 0) {
        throw CryptoException("The inside or out cannot be empty.")
    }
    if(out.size != Int64(RC2_BLOCK)) {
        throw CryptoException("The out length should be ${RC2_BLOCK} byte.")
    }
    if(setKeyFlag != 1) {
        throw CryptoException("Please set the key first.")
    }
    cjRc2EcbEncrypt(inside, out, key, enc)
}
/**
 * Encryption and decryption
 *
 * @param inside - input data
 * @param out - output buffer, length of an encrypted block: 8
 * @param ks - RC2KEY
 * @param iv - Offset
 * @param enc - RC2_ENCRYPT / RC2_DECRYPT
 *
 * @return Unit
 * @since 0.32.5
 */
public func rc2CbcEncrypt(inside: Array<UInt8>, out: Array<UInt8>, ks: RC2KEY, iv: Array<UInt8>, enc: Int32): Unit {
    if(inside.size <= 0 || iv.size <= 0) {
        throw CryptoException("The inside or iv cannot be empty.")
    }
    if(setKeyFlag != 1) {
        throw CryptoException("Please set the key first.")
    }
    if(out.size != Int64(RC2_BLOCK)) {
        throw CryptoException("The out length should be ${RC2_BLOCK} byte.")
    }
    cjRc2CbcEncrypt(inside, out, inside.size, ks, iv, enc)
}

/**
 * The Function is rc2Ofb64Encrypt
 *
 * @param inside - input data
 * @param out - output buffer, length of an encrypted block: 8
 * @param schedule - RC2KEY
 * @param ivec - Offset
 *
 * @return Unit
 * @since 0.32.5
 */
public func rc2Ofb64Encrypt(inside: Array<UInt8>, out: Array<UInt8>, schedule: RC2KEY, ivec: Array<UInt8>, num: Int32): Unit {
    if(inside.size <= 0 || ivec.size <= 0) {
        throw CryptoException("The inside or iv cannot be empty.")
    }
    if(out.size != Int64(RC2_BLOCK)) {
        throw CryptoException("The out length should be ${RC2_BLOCK} byte.")
    }
    if(setKeyFlag != 1) {
        throw CryptoException("Please set the key first.")
    }
    if(num >= RC2_BLOCK || num < 0) {
        throw CryptoException("0 <= num < ${RC2_BLOCK}.")
    }
    cjRc2Ofb64Encrypt(inside, out, inside.size, schedule, ivec, num)
}

/**
 * The Function is rc2Cfb64Encrypt
 *
 * @param inside - input data
 * @param out - output buffer, length of an encrypted block: 8
 * @param schedule - RC2KEY
 * @param ivec - Offset
 * @param num - Offset index
 * @param enc - RC2_ENCRYPT / RC2_DECRYPT
 *
 * @return Unit
 * @since 0.32.5
 */
public func rc2Cfb64Encrypt(inside: Array<UInt8>, out: Array<UInt8>, schedule: RC2KEY, ivec: Array<UInt8>, num: Int32, enc: Int32): Unit {
    if(inside.size <= 0 || ivec.size <= 0) {
        throw CryptoException("The inside or iv cannot be empty.")
    }
    if(out.size != Int64(RC2_BLOCK)) {
        throw CryptoException("The out length should be ${RC2_BLOCK} byte.")
    }
    if(num >= Int32(ivec.size) || num < 0) {
        throw CryptoException("The num is not in the index of ivec.")
    }
    if(setKeyFlag != 1) {
        throw CryptoException("Please set the key first.")
    }
    cjRc2Cfb64Encrypt(inside, out, inside.size, schedule, ivec, num, enc)
}