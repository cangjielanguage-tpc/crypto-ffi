/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 *
 * This is a class that provides sha256
 */

package sha256cj
from cryptocj import utils.*
from encoding import hex.*

public let SHA256_DIGEST_LENGTH: Int64 = 32

/**
 * The class is SHA256CTX
 * @author guo_tingtingtekla
 * @since 0.32.5
 */
public class SHA256CTX {
    let ptr: CPointer<SHA256_CTX>

    /**
     * The Function is init SHA256CTX
     *
     * @since 0.32.5
     */
    public init() {
        /*
         * struct SHA256_CTX: 
         * UInt32: 4 * 28 = 112
         * plus: 112
         */
        var ptr = unsafe { malloc(112) }
        var p = CPointer<SHA256_CTX>(ptr)
        this.ptr = p
        unsafe { SHA256_Init(p) }
    }
}

/**
 * The Function is sha256Update
 *
 * @param c - SHA256CTX
 * @param data - input data
 * @param len - input data len
 *
 * @return Unit
 * @since 0.32.5
 */
public func sha256Update(c: SHA256CTX, data: String): Unit {
    if(data.size <= 0) {
        throw CryptoException("The data can not be empty.")
    }
    return cjSha256Update(c, data.toUtf8Array(), Int32(data.size))
}

/**
 * The Function is sha256Final
 *
 * @param md - output data
 * @param c - SHA256CTX
 *
 * @return Unit
 * @since 0.32.5
 */
public func sha256Final(md: Array<UInt8>, c: SHA256CTX): Unit {
    if(md.size < 32) {
        throw CryptoException("sha256Final: The length of md is greater than or equal to ${SHA256_DIGEST_LENGTH}.")
    }
    return cjSha256Final(md, c)
}

/**
 * sha256
 *
 * @param data - input data
 * @param n - input data len
 * @param md - output data
 *
 * @return Unit
 * @since 0.32.5
 */
public func sha256(data: String, md: Array<UInt8>): Unit {
    if(data.size <= 0) {
        throw CryptoException("The data cannot be empty.")
    }
    if(md.size < 32) {
        throw CryptoException("sha256: The length of md is greater than or equal to ${SHA256_DIGEST_LENGTH}.")
    }
    return cjSha256(data, Int32(data.size), md)
}
