/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 *
 * This is a class that provides md5
 */

package rc4cj
from cryptocj import utils.*

/**
 * The class is RC4KEY
 * @author guo_tingtingtekla
 * @since 0.32.5
 */
public class RC4KEY {
    let rcptr: CPointer<RC4_KEY>

    /**
     * The Function is init constructor
     *
     * @since 0.32.5
     */
    public init() {
        /*
         * struct RC4_KEY: 
         * UInt32: 4 * 256 = 1024
         * Int32: 4 * 2 = 8
         * plus: 1032
         */
        var ptr = unsafe { malloc(1032) }
        var p = CPointer<RC4_KEY>(ptr)
        this.rcptr = p
    }

}

var setKeyFlag: Int32 = 0

/**
 * The Function is rc4SetKey
 *
 * @param key of RC4KEY
 * @param len of Int32
 * @param data of Array<UInt8>
 *
 * @return Type of Unit
 * @since 0.32.5
 */
public func rc4SetKey(key: RC4KEY, data: Array<UInt8>): Unit {
    setKeyFlag = 1
    if(data.size <= 0) {
        throw CryptoException("Key length is greater than 0.")
    }
    return cjRc4SetKey(key, Int32(data.size), data)
}

/**
 * The Function is rc4
 *
 * @param key of RC4KEY
 * @param len of Int32
 * @param indata of Array<UInt8>
 * @param outdata of Array<UInt8>
 *
 * @return Type of Unit
 * @since 0.32.5
 */
public func rc4(key: RC4KEY, indata: Array<UInt8>, outdata: Array<UInt8>): Unit {
    if(indata.size <= 0 || outdata.size <= 0) {
        throw CryptoException("The indata or outdata cannot be empty.")
    }
    if(setKeyFlag != 1) {
        throw CryptoException("Please set the key first.")
    }
    return cjRc4(key, Int32(indata.size), indata, outdata)
}

