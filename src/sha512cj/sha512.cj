/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 *
 * This is a class that provides sha512
 */

package sha512cj
from cryptocj import utils.*
from encoding import hex.*

public let SHA512_DIGEST_LENGTH: Int64 = 64

/**
 * The class is SHA512CTX
 * @author guo_tingtingtekla
 * @since 0.32.5
 */
public class SHA512CTX {
    let ptr: CPointer<SHA512_CTX>

    /**
     * The Function is init SHA512CTX
     *
     * @since 0.32.5
     */
    public init() {
        var ptr = unsafe { malloc(240) }
        var p = CPointer<SHA512_CTX>(ptr)
        this.ptr = p
        unsafe { SHA512_Init(p) }
    }
}

/**
 * The Function is sha512Update
 *
 * @param c - SHA512CTX
 * @param data - input data
 * @param len - input data len
 *
 * @return Unit
 * @since 0.32.5
 */
public func sha512Update(c: SHA512CTX, data: String): Unit {
    if(data.size <= 0) {
        throw CryptoException("The data can not be empty.")
    }
    return cjSha512Update(c, data.toUtf8Array(), Int32(data.size))
}

/**
 * The Function is sha512Final
 *
 * @param md - output data
 * @param c - SHA512CTX
 *
 * @return Unit
 * @since 0.32.5
 */
public func sha512Final(md: Array<UInt8>, c: SHA512CTX): Unit {
    if(md.size < 64) {
        throw CryptoException("sha512Final: The length of md is greater than or equal to ${SHA512_DIGEST_LENGTH}.")
    }
    return cjSha512Final(md, c)
}

/**
 * sha512
 *
 * @param data - input data 
 * @param n -  input data length
 * @param md - output data
 *
 * @return Unit
 * @since 0.32.5
 */
public func sha512(data: String, md: Array<UInt8>): Unit {
    if(data.size <= 0) {
        throw CryptoException("The data cannot be empty.")
    }
    if(md.size < 64) {
        throw CryptoException("sha512: The length of md is greater than or equal to ${SHA512_DIGEST_LENGTH}.")
    }
    return cjSha512(data, Int32(data.size), md)
}
