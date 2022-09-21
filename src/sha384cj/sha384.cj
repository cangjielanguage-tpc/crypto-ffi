/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 *
 * This is a class that provides sha384
 */

package sha384cj
from encoding import hex.*

public let SHA384_DIGEST_LENGTH: Int64 = 48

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
        var ptr = unsafe { malloc(120) }
        var p = unsafe { CPointer<SHA512_CTX>(ptr) }
        this.ptr = p
        unsafe { SHA384_Init(p) }
    }
}

/**
 * The Function is sha384Update
 *
 * @param c - SHA512CTX
 * @param data - input data
 * @param len - input data length
 *
 * @return Int32
 * @since 0.32.5
 */
public func sha384Update(c: SHA512CTX, data: String, len: Int32): Int32 {
    return cjSha384Update(c, data.toUtf8Array(), len)
}

/**
 * The Function is sha384Final
 *
 * @param md - output data
 * @param c - SHA512CTX
 *
 * @return Int32
 * @since 0.32.5
 */
public func sha384Final(md: Array<UInt8>, c: SHA512CTX): Int32 {
    return cjSha384Final(md, c)
}

/**
 * sha384
 *
 * @param data - input data 
 * @param n - input data len
 * @param md - output data
 *
 * @return Array<UInt8>
 * @since 0.32.5
 */
public func sha384(data: String, n: Int32, md: Array<UInt8>): Array<UInt8> {
    var res = cjSha384(data, n, md)
    return res.toUtf8Array()
}
