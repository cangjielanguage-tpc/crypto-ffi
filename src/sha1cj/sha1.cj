/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 *
 * This is a class that provides sha1
 */

package sha1cj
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
        var ptr = unsafe { malloc(120) }
        var p = unsafe { CPointer<SHA_CTX>(ptr) }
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
 * @return Int32
 * @since 0.32.5
 */
public func sha1Update(c: SHACTX, data: String): Int32 {
    return cjSha1Update(c, data.toUtf8Array(), Int32(data.size))
}

/**
 * The Function is sha1Final
 *
 * @param md - output data
 * @param c - SHACTX
 *
 * @return Type of Int32
 * @since 0.32.5
 */
public func sha1Final(md: Array<UInt8>, c: SHACTX): Int32 {
    return cjSha1Final(md, c)
}

/**
 * sha1
 *
 * @param data - input data
 * @param n - input data length
 * @param md - output data length
 *
 * @return Array<UInt8>
 * @since 0.32.5
 */
public func sha1(data: String, md: Array<UInt8>): Array<UInt8> {
    var res = cjSha1(data, Int32(data.size), md)
    return res.toUtf8Array()
}
