/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is HMAC.
 */
package hmaccj

from cryptocj import utils.*
from std import io.*

/**
 * Summary Type
 *
 * @since 0.34.3
 */
public enum AlgorithmType <: ToString{
    | SHA1		
    | SHA224		
    | SHA256		
    | SHA384		
    | SHA512	
    | MD5

    public func toString(): String {
        match (this) {
            case SHA1 => "SHA1"
            case SHA224 => "SHA224"
            case SHA256 => "SHA256"
            case SHA384 => "SHA384"
            case SHA512 => "SHA512"
            case MD5 => "MD5"
        }
    } 
    public func getBits(): Int32 {
        match (this) {
            case SHA1 => 20
            case SHA224 => 28
            case SHA256 => 32
            case SHA384 => 48
            case SHA512 => 64
            case MD5 => 16
        }
    }	

}

/**
 * hmacInit、hmacUpdate、hmacFinal Combined use for digest encryption.
 *
 * @since 0.34.3
 */
public class HMACCJ {
    var ctxPtr: UInt64 = 0
    var algorithmPtr: AlgorithmType = AlgorithmType.MD5

    /*
     * Initialize HMACCJ
     */
    public init() {
        this.ctxPtr = unsafe { HMAC_CTX_new_c() }
    }

    /*
     * Hmac digest calculation initialization
     * 
     * @params key - secret key
     * @params algorithm - Summary Type
     *
     * @return Unit 
     */
    public func hmacInit(key: Array<UInt8>, algorithm: AlgorithmType): Unit {
        if(key.size <= 0) {
            throw CryptoException("The key cannot be empty.")
        }
        this.algorithmPtr = algorithm
        hmacInitC(this.ctxPtr, key, Int32(key.size), this.algorithmPtr.toString())
    }

    /*
     * Perform summary calculation. This function can be run multiple times to summarize multiple data.
     * 
     * @params data - Data requiring HMAC operation
     *
     * @return Unit 
     */
    public func hmacUpdate(data: Array<UInt8>): Unit {
        if(data.size <= 0) {
            throw CryptoException("The data cannot be empty.")
        }
        hmacUpdateC(this.ctxPtr, data, Int32(data.size))
    }

    /*
     * Perform summary calculation and use it together with hmacInit and hmacUpdate.
     * 
     * @params md - Store HMAC values
     *
     * @return Unit 
     */
    public func hmacFinal(md: Array<UInt8>): Unit {
        if(md.size != Int64(this.algorithmPtr.getBits())) {
            throw CryptoException("The md size should be ${this.algorithmPtr.getBits()}.")
        }
        hmacFinalC(this.ctxPtr, md, 0)
    }

}

/*
 * Total digest algorithm
 * 
 * @params algorithm - Summary Type
 * @params key - secret key
 * @params data - Data requiring HMAC operation
 * @params md - Store HMAC values
 *
 * @return Unit
 */
public func hmac(algorithm: AlgorithmType, key: Array<UInt8>, data: Array<UInt8>, md: Array<UInt8>): Unit {
    if(key.size <= 0) {
        throw CryptoException("The key cannot be empty.")
    }
    if(data.size <= 0) {
        throw CryptoException("The data cannot be empty.")
    }
    if(md.size != Int64(algorithm.getBits())) {
        throw CryptoException("The md size should be ${algorithm.getBits()}.")
    }
    hmacC(algorithm, key, Int32(key.size), data, Int32(data.size), md, 0)
}

