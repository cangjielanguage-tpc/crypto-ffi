/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 *
 * This is a class that provides sha256
 */

package sha256cj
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
        var ptr = unsafe { malloc(120) }
        var p = unsafe { CPointer<SHA256_CTX>(ptr) }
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
 * @return Int32
 * @since 0.32.5
 */
public func sha256Update(c: SHA256CTX, data: String): Int32 {
    return cjSha256Update(c, data.toUtf8Array(), Int32(data.size))
}

/**
 * The Function is sha256Final
 *
 * @param md - output data
 * @param c - SHA256CTX
 *
 * @return Type of Int32
 * @since 0.32.5
 */
public func sha256Final(md: Array<UInt8>, c: SHA256CTX): Int32 {
    return cjSha256Final(md, c)
}

/**
 * sha256
 *
 * @param data - input data
 * @param n - input data len
 * @param md - output data
 *
 * @return Array<UInt8>
 * @since 0.32.5
 */
public func sha256(data: String, md: Array<UInt8>): Array<UInt8> {
    var res = cjSha256(data, Int32(data.size), md)
    return res.toUtf8Array()
}
