/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is md5.
 */
package md5cj

from cryptocj import utils.*
from encoding import hex.*
from std import io.*

public let MD5_DIGEST_LENGTH: Int64 = 16

/**
 * The class is MD5CTX
 * @author guo_tingtingtekla
 * @since 0.32.5
 */
public class MD5CTX {
    let md5ptr: CPointer<MD5_CTX>

    /**
     * The Function is init md5
     *
     * @since 0.32.5
     */
    public init() {
        /*
         * struct MD5_CTX: 
         * UInt32: 4 * 23 = 92
         * plus: 92
         */
        var ptr = unsafe { malloc(92) }
        var p = CPointer<MD5_CTX>(ptr) 
        this.md5ptr = p
        unsafe { MD5_Init(p) }
    }
}

/**
 * Call this function circularly to add different data together to calculate MD5. If successful, 1 will be returned. If unsuccessful, 0 will be returned
 *
 * @param MD5CTX - init MD5CTX
 * @param data - data to be encrypted
 * @param len - length of data to be encrypted
 *
 * @return Int32 - success: 1, failure: 0
 * @since 0.32.5
 */
public func md5Update(c: MD5CTX, data: String): Unit {
    if(data.size <= 0) {
        throw CryptoException("The data cannot be empty.")
    }
    return cjMd5Update(c, data.toUtf8Array(), Int32(data.size))
}

/**
 * The Function is md5Final
 *
 * @param md - encrypted data
 * @param c - init MD5CTX
 *
 * @return Int32 - success: 1, failure: 0
 * @since 0.32.5
 */
public func md5Final(md: Array<UInt8>, c: MD5CTX): Unit {
    if(md.size < 16) {
        throw CryptoException("md5Final: The length of md is greater than or equal to ${MD5_DIGEST_LENGTH}.")
    }
    return cjMd5Final(md, c)
}

/**
 * md5
 *
 * @param data -data to be encrypted
 * @param n - length of data to be encrypted
 * @param md - encrypted data
 *
 * @return Type of Array<UInt8>
 * @since 0.32.5
 */
public func md5(data: String, md: Array<UInt8>): Unit {
    if(data.size <= 0) {
        throw CryptoException("The data cannot be empty.")
    }
    if(md.size < 16) {
        throw CryptoException("md5: The length of md is greater than or equal to ${MD5_DIGEST_LENGTH}.")
    }
    return cjMd5(data, Int32(data.size), md)
}

/**
 * The Function is md5HexToString, len is 32
 *
 * @param md - data
 *
 * @return String - result
 * @since 0.32.5
 */
public func md5HexToString(md: Array<UInt8>): String {
    return toHexString(md).substring(0, MD5_DIGEST_LENGTH * 2)
}