/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 *
 * This is a class that provides sha512
 */

package sha512cj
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
        var ptr = unsafe { malloc(120) }
        var p = unsafe { CPointer<SHA512_CTX>(ptr) }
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
 * @return Int32
 * @since 0.32.5
 */
public func sha512Update(c: SHA512CTX, data: String): Int32 {
    return cjSha512Update(c, data.toUtf8Array(), Int32(data.size))
}

/**
 * The Function is sha512Final
 *
 * @param md - output data
 * @param c - SHA512CTX
 *
 * @return Type of Int32
 * @since 0.32.5
 */
public func sha512Final(md: Array<UInt8>, c: SHA512CTX): Int32 {
    return cjSha512Final(md, c)
}

/**
 * sha512
 *
 * @param data - input data 
 * @param n -  input data length
 * @param md - output data
 *
 * @return Array<UInt8>
 * @since 0.32.5
 */
public func sha512(data: String, md: Array<UInt8>): Array<UInt8> {
    var res = cjSha512(data, Int32(data.size), md)
    return res.toUtf8Array()
}
