/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */

package aescj
from cryptocj import utils.*
from std import io.*
from std import ffi.c.*

@c
public struct AES_KEY {
    var rd_key_0: UInt32 = 0
    var rd_key_1: UInt32 = 0
    var rd_key_2: UInt32 = 0
    var rd_key_3: UInt32 = 0
    var rd_key_4: UInt32 = 0
    var rd_key_5: UInt32 = 0
    var rd_key_6: UInt32 = 0
    var rd_key_7: UInt32 = 0
    var rd_key_8: UInt32 = 0
    var rd_key_9: UInt32 = 0
    var rd_key_10: UInt32 = 0
    var rd_key_11: UInt32 = 0
    var rd_key_12: UInt32 = 0
    var rd_key_13: UInt32 = 0
    var rd_key_14: UInt32 = 0
    var rd_key_15: UInt32 = 0
    var rd_key_16: UInt32 = 0
    var rd_key_17: UInt32 = 0
    var rd_key_18: UInt32 = 0
    var rd_key_19: UInt32 = 0
    var rd_key_20: UInt32 = 0
    var rd_key_21: UInt32 = 0
    var rd_key_22: UInt32 = 0
    var rd_key_23: UInt32 = 0
    var rd_key_24: UInt32 = 0
    var rd_key_25: UInt32 = 0
    var rd_key_26: UInt32 = 0
    var rd_key_27: UInt32 = 0
    var rd_key_28: UInt32 = 0
    var rd_key_29: UInt32 = 0
    var rd_key_30: UInt32 = 0
    var rd_key_31: UInt32 = 0
    var rd_key_32: UInt32 = 0
    var rd_key_33: UInt32 = 0
    var rd_key_34: UInt32 = 0
    var rd_key_35: UInt32 = 0
    var rd_key_36: UInt32 = 0
    var rd_key_37: UInt32 = 0
    var rd_key_38: UInt32 = 0
    var rd_key_39: UInt32 = 0
    var rd_key_40: UInt32 = 0
    var rd_key_41: UInt32 = 0
    var rd_key_42: UInt32 = 0
    var rd_key_43: UInt32 = 0
    var rd_key_44: UInt32 = 0
    var rd_key_45: UInt32 = 0
    var rd_key_46: UInt32 = 0
    var rd_key_47: UInt32 = 0
    var rd_key_48: UInt32 = 0
    var rd_key_49: UInt32 = 0
    var rd_key_50: UInt32 = 0
    var rd_key_51: UInt32 = 0
    var rd_key_52: UInt32 = 0
    var rd_key_53: UInt32 = 0
    var rd_key_54: UInt32 = 0
    var rd_key_55: UInt32 = 0
    var rd_key_56: UInt32 = 0
    var rd_key_57: UInt32 = 0
    var rd_key_58: UInt32 = 0
    var rd_key_59: UInt32 = 0
    var rounds: Int32 = 0
}


foreign func AES_set_encrypt_key(userKey: CPointer<UInt8>, bits: Int32, key: CPointer<AES_KEY>): Int32

foreign func AES_set_decrypt_key(userKey: CPointer<UInt8>, bits: Int32, key: CPointer<AES_KEY>): Int32

foreign func AES_encrypt(`in`: CPointer<UInt8>, out: CPointer<UInt8>, key: CPointer<AES_KEY>): CPointer<Unit>

foreign func AES_decrypt(`in`: CPointer<UInt8>, out: CPointer<UInt8>, key: CPointer<AES_KEY>): CPointer<Unit>

foreign func AES_ecb_encrypt(`in`: CPointer<UInt8>, out: CPointer<UInt8>, key: CPointer<AES_KEY>, enc: Int32): CPointer<Unit>

foreign func AES_cbc_encrypt(`in`: CPointer<UInt8>, out: CPointer<UInt8>, length: Int32, key: CPointer<AES_KEY>, ivec: CPointer<UInt8>, enc: Int32): CPointer<Unit>

foreign func AES_cfb128_encrypt(`in`: CPointer<UInt8>, out: CPointer<UInt8>, length: Int32, key: CPointer<AES_KEY>, ivec: CPointer<UInt8>, num: CPointer<Int32>, enc: Int32): CPointer<Unit>

foreign func AES_cfb1_encrypt(`in`: CPointer<UInt8>, out: CPointer<UInt8>, length: Int32, key: CPointer<AES_KEY>, ivec: CPointer<UInt8>, num: CPointer<Int32>, enc: Int32): CPointer<Unit>

foreign func AES_cfb8_encrypt(`in`: CPointer<UInt8>, out: CPointer<UInt8>, length: Int32, key: CPointer<AES_KEY>, ivec: CPointer<UInt8>, num: CPointer<Int32>, enc: Int32): CPointer<Unit>

foreign func AES_ofb128_encrypt(`in`: CPointer<UInt8>, out: CPointer<UInt8>, length: Int32, key: CPointer<AES_KEY>, ivec: CPointer<UInt8>, num: CPointer<Int32>): CPointer<Unit>

foreign func AES_ige_encrypt(`in`: CPointer<UInt8>, out: CPointer<UInt8>, length: Int32, key: CPointer<AES_KEY>, ivec: CPointer<UInt8>, enc: Int32): CPointer<Unit>

foreign func AES_bi_ige_encrypt(`in`: CPointer<UInt8>, out: CPointer<UInt8>, length: Int32, key: CPointer<AES_KEY>, key2: CPointer<AES_KEY>, ivec: CPointer<UInt8>, enc: Int32): CPointer<Unit>

foreign func AES_wrap_key(key: CPointer<AES_KEY>, iv: CPointer<UInt8>, out: CPointer<UInt8>, `in`: CPointer<UInt8>, inlen: UInt32): Int32

foreign func AES_unwrap_key(key: CPointer<AES_KEY>, iv: CPointer<UInt8>, out: CPointer<UInt8>, `in`: CPointer<UInt8>, inlen: UInt32): Int32

foreign func malloc(size: UIntNative): CPointer<Unit>

foreign func free(p: CPointer<Int32>): Unit


public func cjAesSetEncryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(userKey) } 
    let ret = unsafe { AES_set_encrypt_key(p1.pointer, bits, key.ptr) }
    if(ret == -1) {
        throw CryptoException("The userKey cannot be empty.")
    }
    if(ret == -2) {
        throw CryptoException("The value of bits should be 128、192、256.")
    }
    unsafe { releaseArrayRawData(p1) }
}

public func cjAesSetDecryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Unit {  
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(userKey) } 
    let ret = unsafe { AES_set_decrypt_key(p1.pointer, bits, key.ptr) }
    if(ret == -1) {
        throw CryptoException("The userKey cannot be empty.")
    }
    if(ret == -2) {
        throw CryptoException("The value of bits should be 128、192、256.")
    }
    unsafe { releaseArrayRawData(p1) }
}

public func cjAesEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    var ret = unsafe { AES_encrypt(p1.pointer, p2.pointer, key.ptr) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
}

public func cjAesDecrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    var ret = unsafe { AES_decrypt(p1.pointer, p2.pointer, key.ptr) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
}

public func cjAesEcbEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, enc: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    var ret = unsafe { AES_ecb_encrypt(p1.pointer, p2.pointer, key.ptr, enc) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
}

public func cjAesCbcEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, length: Int32, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    let p3: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(ivec) } 
    var ret = unsafe { AES_cbc_encrypt(p1.pointer, p2.pointer, length, key.ptr, p3.pointer, enc) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    unsafe { releaseArrayRawData(p3) }
}

public func cjAesCfb128Encrypt(inside: Array<UInt8>, outside: Array<UInt8>, length: Int32, key: AESKEY, ivec: Array<UInt8>, num: Int32, enc: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    let p3: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(ivec) } 
    
    let ptr = unsafe { malloc(4) }
    let p4 = unsafe {CPointer<Int32>(ptr)}
    unsafe { p4.write(num)}

    var ret = unsafe { AES_cfb128_encrypt(p1.pointer, p2.pointer, length, key.ptr, p3.pointer, p4, enc) }
    unsafe { free(p4) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    unsafe { releaseArrayRawData(p3) }
}

public func cjAesCfb1Encrypt(inside: Array<UInt8>, outside: Array<UInt8>, length: Int32, key: AESKEY, ivec: Array<UInt8>, num: Int32, enc: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    let p3: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(ivec) } 
    
    let ptr = unsafe { malloc(4) }
    let p4 = unsafe {CPointer<Int32>(ptr)}
    unsafe { p4.write(num)}

    var ret = unsafe { AES_cfb1_encrypt(p1.pointer, p2.pointer, length, key.ptr, p3.pointer, p4, enc) }
    unsafe { free(p4) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    unsafe { releaseArrayRawData(p3) }
}

public func cjAesCfb8Encrypt(inside: Array<UInt8>, outside: Array<UInt8>, length: Int32, key: AESKEY, ivec: Array<UInt8>, num: Int32, enc: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    let p3: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(ivec) } 
    
    let ptr = unsafe { malloc(4) }
    let p4 = unsafe {CPointer<Int32>(ptr)}
    unsafe { p4.write(num)}

    var ret = unsafe { AES_cfb8_encrypt(p1.pointer, p2.pointer, length, key.ptr, p3.pointer, p4, enc) }
    unsafe { free(p4) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    unsafe { releaseArrayRawData(p3) }
}

public func cjAesOfb128Encrypt(inside: Array<UInt8>, outside: Array<UInt8>, length: Int32, key: AESKEY, ivec: Array<UInt8>, num: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    let p3: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(ivec) } 
    
    let ptr = unsafe { malloc(4) }
    let p4 = unsafe {CPointer<Int32>(ptr)}
    unsafe { p4.write(num)}

    var ret = unsafe { AES_ofb128_encrypt(p1.pointer, p2.pointer, length, key.ptr, p3.pointer, p4) }
    unsafe { free(p4) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    unsafe { releaseArrayRawData(p3) }
}

public func cjAesIgeEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, length: Int32, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    let p3: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(ivec) } 
    
    var ret = unsafe { AES_ige_encrypt(p1.pointer, p2.pointer, length, key.ptr, p3.pointer, enc) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    unsafe { releaseArrayRawData(p3) }
}

public func cjAesBiIgeEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, length: Int32, key: AESKEY, key2: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    let p3: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(ivec) } 
    
    var ret = unsafe { AES_bi_ige_encrypt(p1.pointer, p2.pointer, length, key.ptr, key2.ptr, p3.pointer, enc) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    unsafe { releaseArrayRawData(p3) }
}

public func cjAesWrapEncrypt(key: AESKEY, ivec: Array<UInt8>, outside: Array<UInt8>, inside: Array<UInt8>, length: UInt32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(ivec) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    let p3: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) } 
    
    var ret = unsafe { AES_wrap_key(key.ptr, p1.pointer, p2.pointer, p3.pointer, length) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    unsafe { releaseArrayRawData(p3) }
}

public func cjAesUnWrapEncrypt(key: AESKEY, ivec: Array<UInt8>, outside: Array<UInt8>, inside: Array<UInt8>, length: UInt32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(ivec) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    let p3: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) } 
    
    var ret = unsafe { AES_unwrap_key(key.ptr, p1.pointer, p2.pointer, p3.pointer, length) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    unsafe { releaseArrayRawData(p3) }
}