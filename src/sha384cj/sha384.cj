/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 *
 * This is a class that provides sha384
 */

package sha384cj
from cryptocj import utils.*
from encoding import hex.*

public let SHA384_DIGEST_LENGTH: Int64 = 48

/**
 * The class is SHA384CTX
 * @author guo_tingtingtekla
 * @since 0.32.5
 */
public class SHA384CTX {
    let ptr: CPointer<SHA512_CTX>

    /**
     * The Function is init SHA384CTX
     *
     * @since 0.32.5
     */
    public init() {
        /*
         * struct SHA256_CTX: 
         * UInt64: 8 * 26 = 112
         * UInt8: 1 * 128 = 128
         * UInt32: 4 * 2 = 8
         * plus: 248
         */
        var ptr = unsafe { malloc(248) }
        var p = CPointer<SHA512_CTX>(ptr)
        this.ptr = p
        unsafe { SHA384_Init(p) }
    }
}

/**
 * The Function is sha384Update
 *
 * @param c - SHA384CTX
 * @param data - input data
 * @param len - input data length
 *
 * @return Unit
 * @since 0.32.5
 */
public func sha384Update(c: SHA384CTX, data: String): Unit {
    if(data.size <= 0) {
        throw CryptoException("The data can not be empty.")
    }
    return cjSha384Update(c, data.toUtf8Array(), Int32(data.size))
}

/**
 * The Function is sha384Final
 *
 * @param md - output data
 * @param c - SHA384CTX
 *
 * @return Unit
 * @since 0.32.5
 */
public func sha384Final(md: Array<UInt8>, c: SHA384CTX): Unit {
    if(md.size < 48) {
        throw CryptoException("sha384Final: The length of md is greater than or equal to ${SHA384_DIGEST_LENGTH}.")
    }
    return cjSha384Final(md, c)
}

/**
 * sha384
 *
 * @param data - input data 
 * @param n - input data len
 * @param md - output data
 *
 * @return Unit
 * @since 0.32.5
 */
public func sha384(data: String, md: Array<UInt8>): Unit {
    if(data.size <= 0) {
        throw CryptoException("The data cannot be empty.")
    }
    if(md.size < 48) {
        throw CryptoException("sha384: The length of md is greater than or equal to ${SHA384_DIGEST_LENGTH}.")
    }
    return cjSha384(data, Int32(data.size), md)
}
