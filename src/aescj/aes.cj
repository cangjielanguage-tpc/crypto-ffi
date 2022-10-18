/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is aes.
 */

package aescj
from cryptocj import utils.*

public let AES_ENCRYPT: Int32 = 1
public let AES_DECRYPT: Int32 = 0
public let AES_BLOCK_SIZE: Int32 = 16 
let default_iv: Array<UInt8> = [0xA6, 0xA6, 0xA6, 0xA6, 0xA6, 0xA6, 0xA6, 0xA6]

/**
 * The class is AESKEY
 * @author guo_tingtingtekla
 * @since 0.32.5
 */
public class AESKEY {
    let ptr: CPointer<AES_KEY>

    /**
     * The Function is init AESKEY
     *
     * @since 0.32.5
     */
    public init() {
        /*
         * struct AES_KEY: 
         * UInt32: 4 * 60 = 240
         * Int32: 4 
         * plus: 244
         */
        var point = unsafe { malloc(244) }
        var p = CPointer<AES_KEY>(point) 
        this.ptr = p
    }
}

var enFlag: Int32 = 0
var deFlag: Int32 = 0

/**
 * set key
 *
 * @param userKey - key len is 16、24、32
 * @param bits -  128、192、256
 * @param key - AESKEY
 *
 * @return Int32
 * @since 0.32.5
 */
public func aesSetEncryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Unit {
    enFlag = 1
    cjAesSetEncryptKey(userKey, bits, key)
}

/**
 * set key
 *
 * @param userKey - key len is 16、24、32
 * @param bits -  128、192、256
 * @param key - AESKEY
 *
 * @return Int32
 * @since 0.32.5
 */
public func aesSetDecryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Unit {
    deFlag = 1
    cjAesSetDecryptKey(userKey, bits, key)
}

/**
 * Encrypt
 *
 * @param inside - input data, length of an encrypted block: 16
 * @param outside - output buffer, length of an encrypted block: 16
 * @param key - AESKEY
 *
 * @return Unit
 * @since 0.32.5
 */
public func aesEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY): Unit {
    if(inside.size <= 0) {
        throw CryptoException("The aesEncrypt of inside length is greater than 0.")
    }
    if(outside.size != Int64(AES_BLOCK_SIZE)) {
        throw CryptoException("outside length is ${AES_BLOCK_SIZE} byte.")
    }
    return cjAesEncrypt(inside, outside, key)
}

/**
 * Decrypt
 *
 * @param inside - input data, length of an encrypted block: 16
 * @param outside - output buffer, length of an encrypted block: 16
 * @param key - AESKEY
 *
 * @return Unit
 * @since 0.32.5
 */
public func aesDecrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY): Unit {
    if(inside.size <= 0) {
        throw CryptoException("The inside length is greater than 0.")
    }
    if(outside.size != Int64(AES_BLOCK_SIZE)) {
        throw CryptoException("outside length is ${AES_BLOCK_SIZE} byte.")
    }
    return cjAesDecrypt(inside, outside, key)
}

/**
 * The Function is aesEcbEncrypt
 *
 * @param inside - input data, length of an encrypted block: 16
 * @param outside - output buffer, length of an encrypted block: 16
 * @param key - AESKEY
 * @param enc - AES_ENCRYPT/AES_DECRYPT
 *
 * @return Type of Unit
 * @since 0.32.5
 */
public func aesEcbEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, enc: Int32): Unit {
    if(inside.size <= 0) {
        throw CryptoException("The inside length is greater than 0.")
    }
    if(outside.size != Int64(AES_BLOCK_SIZE)) {
        throw CryptoException("outside length is ${AES_BLOCK_SIZE} byte.")
    }
    if(enFlag == 0 && enc == AES_ENCRYPT) {
        throw CryptoException("Please set the encrypto key first.")
    }
    if(deFlag == 0 && enc == AES_DECRYPT) {
        throw CryptoException("Please set the decrypto key first.")
    }
    return cjAesEcbEncrypt(inside, outside, key, enc)
}

/**
 * The Function is aesCbcEncrypt
 *
 * @param inside - input data, length of an encrypted block: 16
 * @param outside - output buffer, length of an encrypted block: 16
 * @param key - AESKEY
 * @param ivec - Array<UInt8>
 * @param enc - AES_ENCRYPT/AES_DECRYPT
 *
 * @return Type of Unit
 * @since 0.32.5
 */
public func aesCbcEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit {
    if(inside.size <= 0) {
        throw CryptoException("The inside length is greater than 0.")
    }
    if(outside.size != Int64(AES_BLOCK_SIZE)) {
        throw CryptoException("outside length is ${AES_BLOCK_SIZE} byte.")
    }
    if(ivec.size != Int64(AES_BLOCK_SIZE)) {
        throw CryptoException("The length of ivec must be ${AES_BLOCK_SIZE} bytes.")
    }
    if(enFlag == 0 && enc == AES_ENCRYPT) {
        throw CryptoException("Please set the encrypto key first.")
    }
    if(deFlag == 0 && enc == AES_DECRYPT) {
        throw CryptoException("Please set the decrypto key first.")
    }
    return cjAesCbcEncrypt(inside, outside, Int32(inside.size), key, ivec, enc)
}

/**
 * The Function is aesCfb128Encrypt
 *
 * @param inside - input data
 * @param outside - output data
 * @param key - AESKEY
 * @param ivec - Array<UInt8>
 * @param enc - AES_ENCRYPT/AES_DECRYPT
 *
 * @return Type of Unit
 * @since 0.33.3
 */
public func aesCfb128Encrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit {
    if(inside.size <= 0) {
        throw CryptoException("The inside length is greater than 0.")
    }
    if(outside.size != inside.size) {
        throw CryptoException("The outside length should be the same as the inside length.")
    }
    if(ivec.size != Int64(AES_BLOCK_SIZE)) {
        throw CryptoException("The length of ivec must be ${AES_BLOCK_SIZE} bytes.")
    }
    if(enFlag != 1) {
        throw CryptoException("Please set the encrypto key first.")
    }
    return cjAesCfb128Encrypt(inside, outside, Int32(inside.size), key, ivec, 0, enc)
}

/**
 * The Function is aesCfb1Encrypt
 *
 * @param inside - input data
 * @param outside - output data
 * @param key - AESKEY
 * @param ivec - Array<UInt8>
 * @param enc - AES_ENCRYPT/AES_DECRYPT
 *
 * @return Type of Unit
 * @since 0.33.3
 */
public func aesCfb1Encrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit {
    if(inside.size <= 0) {
        throw CryptoException("The inside length is greater than 0.")
    }
    if(outside.size != inside.size) {
        throw CryptoException("The outside length should be the same as the inside length.")
    }
    if(ivec.size != Int64(AES_BLOCK_SIZE)) {
        throw CryptoException("The length of ivec must be ${AES_BLOCK_SIZE} bytes.")
    }
    if(enFlag != 1) {
        throw CryptoException("Please set the encrypto key first.")
    }
    return cjAesCfb1Encrypt(inside, outside, Int32(inside.size) * 8, key, ivec, 0, enc)
}

/**
 * The Function is aesCfb8Encrypt
 *
 * @param inside - input data
 * @param outside - output data
 * @param key - AESKEY
 * @param ivec - Array<UInt8>
 * @param enc - AES_ENCRYPT/AES_DECRYPT
 *
 * @return Type of Unit
 * @since 0.33.3
 */
public func aesCfb8Encrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit {
    if(inside.size <= 0) {
        throw CryptoException("The inside length is greater than 0.")
    }
    if(outside.size != inside.size) {
        throw CryptoException("The outside length should be the same as the inside length.")
    }
    if(ivec.size != Int64(AES_BLOCK_SIZE)) {
        throw CryptoException("The length of ivec must be ${AES_BLOCK_SIZE} bytes.")
    }
    if(enFlag != 1) {
        throw CryptoException("Please set the encrypto key first.")
    }
    return cjAesCfb8Encrypt(inside, outside, Int32(inside.size), key, ivec, 0, enc)
}

/**
 * The Function is aesOfb128Encrypt
 *
 * @param inside - input data
 * @param outside - output data
 * @param key - AESKEY
 * @param ivec - Array<UInt8>
 *
 * @return Type of Unit
 * @since 0.33.3
 */
public func aesOfb128Encrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>): Unit {
    if(inside.size <= 0) {
        throw CryptoException("The inside length is greater than 0.")
    }
    if(outside.size != inside.size) {
        throw CryptoException("The outside length should be the same as the inside length.")
    }
    if(ivec.size != Int64(AES_BLOCK_SIZE)) {
        throw CryptoException("The length of ivec must be ${AES_BLOCK_SIZE} bytes.")
    }
    if(enFlag != 1) {
        throw CryptoException("Please set the encrypto key first.")
    }
    return cjAesOfb128Encrypt(inside, outside, Int32(inside.size), key, ivec, 0)
}

/**
 * The Function is aesIgeEncrypt
 *
 * @param inside - input data
 * @param outside - output data
 * @param key - AESKEY
 * @param ivec - Array<UInt8>
 *
 * @return Type of Unit
 * @since 0.33.3
 */
public func aesIgeEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit {
    if(outside.size != inside.size) {
        throw CryptoException("The outside length should be the same as the inside length.")
    }
    if(inside.size <= 0 || inside.size % Int64(AES_BLOCK_SIZE) != 0) {
        throw CryptoException("The length of inside must be an integral multiple of ${AES_BLOCK_SIZE}.")
    }
    if(ivec.size != Int64(AES_BLOCK_SIZE * 2)) {
        throw CryptoException("The length of ivec must be ${AES_BLOCK_SIZE * 2} bytes.")
    }
    if(enFlag == 0 && enc == AES_ENCRYPT) {
        throw CryptoException("Please set the encrypto key first.")
    }
    if(deFlag == 0 && enc == AES_DECRYPT) {
        throw CryptoException("Please set the decrypto key first.")
    }
    return cjAesIgeEncrypt(inside, outside, Int32(inside.size), key, ivec, enc)
}

/**
 * The Function is aesBiIgeEncrypt
 *
 * @param inside - input data
 * @param outside - output data
 * @param key - AESKEY
 * @param ivec - Array<UInt8>
 *
 * @return Type of Unit
 * @since 0.33.3
 */
public func aesBiIgeEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit {
    if(outside.size != inside.size) {
        throw CryptoException("The outside length should be the same as the inside length.")
    }
    if(ivec.size != Int64(AES_BLOCK_SIZE * 4)) {
        throw CryptoException("The length of ivec must be ${AES_BLOCK_SIZE * 4} bytes.")
    }
    if(inside.size <= 0 || inside.size % Int64(AES_BLOCK_SIZE) != 0) {
        throw CryptoException("The length of inside must be an integral multiple of ${AES_BLOCK_SIZE}.")
    }
    if(enFlag == 0 && enc == AES_ENCRYPT) {
        throw CryptoException("Please set the encrypto key first.")
    }
    if(deFlag == 0 && enc == AES_DECRYPT) {
        throw CryptoException("Please set the decrypto key first.")
    }
    return cjAesBiIgeEncrypt(inside, outside, Int32(inside.size), key, key, ivec, enc)
}

/**
 * The Function is aesWrapEncrypt
 *
 * @param inside - input data
 * @param outside - output data
 * @param key - AESKEY
 * @param ivec - Array<UInt8>
 *
 * @return Type of Unit
 * @since 0.33.3
 */
public func aesWrapEncrypt(key: AESKEY, ivec: Array<UInt8>, outside: Array<UInt8>, inside: Array<UInt8>): Unit {
    if(outside.size < (inside.size + 8)) {
        throw CryptoException("The minimum outside is inside.size + 8.")
    }
    if(ivec.size != 8 && ivec.size != 0) {
        throw CryptoException("The length of ivec must be 8 bytes.")
    }
    if(inside.size < 16 || inside.size % 8 != 0) {
        throw CryptoException("The length of inside must be an integral multiple of 8 and inside.size >= 16.")
    }
    if(enFlag == 0) {
        throw CryptoException("Please set the encrypto key first.")
    }
    if(ivec.size == 0) {
        return cjAesWrapEncrypt(key, default_iv, outside, inside, UInt32(inside.size)) 
    }
    return cjAesWrapEncrypt(key, ivec, outside, inside, UInt32(inside.size))
}

/**
 * The Function is aesWrapEncrypt
 *
 * @param inside - input data
 * @param outside - output data
 * @param key - AESKEY
 * @param ivec - Array<UInt8>
 *
 * @return Type of Unit
 * @since 0.33.3
 */
public func aesUnWrapEncrypt(key: AESKEY, ivec: Array<UInt8>, outside: Array<UInt8>, inside: Array<UInt8>): Unit {
    if(outside.size < (inside.size - 8) ) {
        throw CryptoException("The minimum outside is inside.size - 8.")
    }
    if(ivec.size != 8 && ivec.size != 0) {
        throw CryptoException("The length of ivec must be 8 bytes.")
    }
    if(inside.size < 24 ||inside.size % 8 != 0) {
        throw CryptoException("The length of inside must be an integral multiple of 8 and inside.size >= 24.")
    }
    if(deFlag == 0) {
        throw CryptoException("Please set the decrypto key first.")
    }
    if(ivec.size == 0) {
        return cjAesUnWrapEncrypt(key, default_iv, outside, inside, UInt32(inside.size))    
    }
    return cjAesUnWrapEncrypt(key, ivec, outside, inside, UInt32(inside.size))
}

