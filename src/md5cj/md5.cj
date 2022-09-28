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
        var ptr = unsafe { malloc(120) }
        var p = unsafe { CPointer<MD5_CTX>(ptr) }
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
public func md5Update(c: MD5CTX, data: String, len: Int32): Int32 {
    if(len != Int32(data.size)) {
        throw CryptoException("len should be ${data.size}.")
    }
    return cjMd5Update(c, data.toUtf8Array(), len)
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
public func md5Final(md: Array<UInt8>, c: MD5CTX): Int32 {
    if(md.size < 16) {
        throw CryptoException("The length of md is greater than or equal to 16.")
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
public func md5(data: String, n: Int32, md: Array<UInt8>): Array<UInt8> {
    if(md.size < 16) {
        throw CryptoException("The length of md is greater than or equal to 16.")
    }
    if(n != Int32(data.size)) {
        throw CryptoException("n should be ${data.size}.")
    }
    var res = cjMd5(data, n, md)
    return res.toUtf8Array()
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