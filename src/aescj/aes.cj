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
 * @param inside - input data
 * @param outside - output data
 * @param key - AESKEY
 *
 * @return Unit
 * @since 0.32.5
 */
public func aesEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY): Unit {
    if(inside.size <= 0 || outside.size <= 0) {
        throw CryptoException("The aesEncrypt of inside or outside length is greater than 0.")
    }
    return cjAesEncrypt(inside, outside, key)
}

/**
 * Decrypt
 *
 * @param inside - input data
 * @param outside - output data
 * @param key - AESKEY
 *
 * @return Unit
 * @since 0.32.5
 */
public func aesDecrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY): Unit {
    if(inside.size <= 0 || outside.size <= 0) {
        throw CryptoException("The inside or outside length of aesDecrypt is greater than 0.")
    }
    return cjAesDecrypt(inside, outside, key)
}

/**
 * The Function is aesEcbEncrypt
 *
 * @param inside - input data
 * @param outside - output data
 * @param key - AESKEY
 * @param enc - AES_ENCRYPT/AES_DECRYPT
 *
 * @return Type of Unit
 * @since 0.32.5
 */
public func aesEcbEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, enc: Int32): Unit {
    if(inside.size <= 0 || outside.size <= 0) {
        throw CryptoException("The inside or outside length of aesEcbEncrypt is greater than 0.")
    }
    return cjAesEcbEncrypt(inside, outside, key, enc)
}

/**
 * The Function is aesCbcEncrypt
 *
 * @param inside - input data
 * @param outside - output data
 * @param length - input data length
 * @param key - AESKEY
 * @param ivec - Array<UInt8>
 * @param enc - AES_ENCRYPT/AES_DECRYPT
 *
 * @return Type of Unit
 * @since 0.32.5
 */
public func aesCbcEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit {
    if(inside.size <= 0 || outside.size <= 0 || ivec.size <= 0) {
        throw CryptoException("The inside or outside or ivec length of aesCbcEncrypt is greater than 0.")
    }
    if(enFlag == 0 && enc == AES_ENCRYPT) {
        throw CryptoException("Please set the encrypto key first.")
    }
    if(deFlag == 0 && enc == AES_DECRYPT) {
        throw CryptoException("Please set the decrypto key first.")
    }
    return cjAesCbcEncrypt(inside, outside, Int32(inside.size), key, ivec, enc)
}
