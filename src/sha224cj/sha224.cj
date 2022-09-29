/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 *
 * This is a class that provides sha224
 */

package sha224cj
from encoding import hex.*

public let SHA224_DIGEST_LENGTH: Int64 = 28

/**
 * The class is SHA224CTX
 * @author guo_tingtingtekla
 * @since 0.32.5
 */
public class SHA224CTX {
    let ptr: CPointer<SHA256_CTX>

    /**
     * The Function is init SHA224CTX
     *
     * @since 0.32.5
     */
    public init() {
        var ptr = unsafe { malloc(120) }
        var p = unsafe { CPointer<SHA256_CTX>(ptr) }
        this.ptr = p
        unsafe { SHA224_Init(p) }
    }
}

/**
 * The Function is sha224Update
 *
 * @param c - SHA224CTX
 * @param data - input data
 * @param len - input data length
 *
 * @return Int32
 * @since 0.32.5
 */
public func sha224Update(c: SHA224CTX, data: String): Int32 {
    return cjSha224Update(c, data.toUtf8Array(), Int32(data.size))
}

/**
 * The Function is sha224Final
 *
 * @param md - output data
 * @param c - SHA224CTX
 *
 * @return Int32
 * @since 0.32.5
 */
public func sha224Final(md: Array<UInt8>, c: SHA224CTX): Int32 {
    return cjSha224Final(md, c)
}

/**
 * sha224
 *
 * @param data - input data
 * @param n - inpput data len
 * @param md - output data
 *
 * @return Array<UInt8>
 * @since 0.32.5
 */
public func sha224(data: String, md: Array<UInt8>): Array<UInt8> {
    var res = cj_SHA224(data, Int32(data.size), md)
    return res.toUtf8Array()
}
