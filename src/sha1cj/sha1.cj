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
    cjSha1Update(c, data.toUtf8Array(), Int32(data.size))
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
    if(md.size != SHA_DIGEST_LENGTH) {
        throw CryptoException("The length of md should be ${SHA_DIGEST_LENGTH}.")
    }
    cjSha1Final(md, c)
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
public func sha1(data: Array<UInt8>, md: Array<UInt8>): Unit {
    if(data.size <= 0) {
        throw CryptoException("The data cannot be empty.")
    }
    if(md.size != SHA_DIGEST_LENGTH) {
        throw CryptoException("The length of md should be ${SHA_DIGEST_LENGTH}.")
    }
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    unsafe { 
        SHA1(p1.pointer, Int32(data.size), p2.pointer) 
        unsafe { releaseArrayRawData(p1) }
        unsafe { releaseArrayRawData(p2) }

    }
    
}
