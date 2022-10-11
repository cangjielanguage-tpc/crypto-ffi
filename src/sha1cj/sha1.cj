/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 *
 * This is a class that provides sha1
 */

package sha1cj
from cryptocj import utils.*
from encoding import hex.*

public let SHA_DIGEST_LENGTH: Int64 = 20

/**
 * The class is SHACTX
 * @author guo_tingtingtekla
 * @since 0.32.5
 */
public class SHACTX {
    let ptr: CPointer<SHA_CTX>

    /**
     * The Function is init SHACTX
     *
     * @since 0.32.5
     */
    public init() {
        /*
         * struct SHA_CTX: 
         * UInt32: 4 * 24 = 96
         * plus: 96
         */
        var ptr = unsafe { malloc(96) }
        var p = CPointer<SHA_CTX>(ptr)
        this.ptr = p
        unsafe { SHA1_Init(p) }
    }
}

/**
 * The Function is sha1Update
 *
 * @param c - SHACTX
 * @param data - input data
 * @param len - input data length
 *
 * @return Unit
 * @since 0.32.5
 */
public func sha1Update(c: SHACTX, data: String): Unit {
    if(data.size <= 0) {
        throw CryptoException("The data can not be empty.")
    }
    return cjSha1Update(c, data.toUtf8Array(), Int32(data.size))
}

/**
 * The Function is sha1Final
 *
 * @param md - output data
 * @param c - SHACTX
 *
 * @return Unit
 * @since 0.32.5
 */
public func sha1Final(md: Array<UInt8>, c: SHACTX): Unit {
    if(md.size < 20) {
        throw CryptoException("sha1Final: The length of md is greater than or equal to ${SHA_DIGEST_LENGTH}.")
    }
    return cjSha1Final(md, c)
}

/**
 * sha1
 *
 * @param data - input data
 * @param n - input data length
 * @param md - output data length
 *
 * @return Unit
 * @since 0.32.5
 */
public func sha1(data: String, md: Array<UInt8>): Unit {
    if(data.size <= 0) {
        throw CryptoException("The data cannot be empty.")
    }
    if(md.size < 20) {
        throw CryptoException("sha1: The length of md is greater than or equal to ${SHA_DIGEST_LENGTH}.")
    }
    return cjSha1(data, Int32(data.size), md)
}
