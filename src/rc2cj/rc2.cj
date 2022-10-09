/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * this file is rc2.
 */

package rc2cj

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

/**
 * Set Key
 *
 * @param key - RC2KEY
 * @param len - key len
 * @param data - key
 * @param bits - bits
 *
 * @return Unit
 * @since 0.32.5
 */
public func rc2SetKey(key: RC2KEY, data: Array<UInt8>, bits: Int32): Unit {
    return cjRc2SetKey(key, Int32(data.size), data, bits)
}

/**
 * Encryption and decryption
 *
 * @param inside - input data
 * @param out - output data
 * @param key - RC2KEY
 * @param enc - RC2_ENCRYPT / RC2_DECRYPT
 *
 * @return Type of Unit
 * @since 0.32.5
 */
public func rc2EcbEncrypt(inside: Array<UInt8>, out: Array<UInt8>, key: RC2KEY, enc: Int32): Unit {
    return cjRc2EcbEncrypt(inside, out, key, enc)
}
/*
/**
 * Encrypt
 *
 * @param data - input data
 * @param key - RC2KEY
 *
 * @return Unit
 * @since 0.32.5
 */
public func rc2Encrypt(data: UInt64, key: RC2KEY): Unit {
    return cjRc2Encrypt(data, key)
}

/**
 * Decrypt
 *
 * @param data - input data
 * @param key - RC2KEY
 *
 * @return Unit
 * @since 0.32.5
 */
public func rc2Decrypt(data: UInt64, key: RC2KEY): Unit {
    return cjRc2Decrypt(data, key)
}
*/
/**
 * Encryption and decryption
 *
 * @param inside - input data
 * @param out - output data
 * @param length - inpute data len
 * @param ks - RC2KEY
 * @param iv - Offset
 * @param enc - RC2_ENCRYPT / RC2_DECRYPT
 *
 * @return Unit
 * @since 0.32.5
 */
public func rc2CbcEncrypt(inside: Array<UInt8>, out: Array<UInt8>, ks: RC2KEY, iv: Array<UInt8>, enc: Int32): Unit {
    return cjRc2CbcEncrypt(inside, out, inside.size, ks, iv, enc)
}

/**
 * The Function is rc2Ofb64Encrypt
 *
 * @param inside - input data
 * @param out - output data
 * @param length - inpute data len
 * @param schedule - RC2KEY
 * @param ivec - Offset
 * @param num - Offset len
 *
 * @return Unit
 * @since 0.32.5
 */
public func rc2Ofb64Encrypt(inside: Array<UInt8>, out: Array<UInt8>, schedule: RC2KEY, ivec: Array<UInt8>): Unit {
    return cjRc2Ofb64Encrypt(inside, out, inside.size, schedule, ivec, Int32(ivec.size))
}