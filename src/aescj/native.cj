/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */

package aescj
from std import io.*
from std import ffi.c.*

@c
public struct AES_KEY {
    var rounds: Int32 = 0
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


    public prop var rd_key: Array<UInt32> {
        get() {
            [rd_key_0, rd_key_1, rd_key_2, rd_key_3, rd_key_4, rd_key_5, rd_key_6, rd_key_7, rd_key_8, 
            rd_key_9, rd_key_10, rd_key_11, rd_key_12, rd_key_13, rd_key_14, rd_key_15, rd_key_16, rd_key_17,
            rd_key_18, rd_key_19, rd_key_20, rd_key_21, rd_key_22, rd_key_23, rd_key_24, rd_key_25, rd_key_26,
            rd_key_27, rd_key_28, rd_key_29, rd_key_30, rd_key_31, rd_key_32, rd_key_33, rd_key_34, rd_key_35,
            rd_key_36, rd_key_37, rd_key_38, rd_key_39, rd_key_40, rd_key_41, rd_key_42, rd_key_43, rd_key_44,
            rd_key_45, rd_key_46, rd_key_47, rd_key_48, rd_key_49, rd_key_50, rd_key_51, rd_key_52, rd_key_53,
            rd_key_54, rd_key_55, rd_key_56, rd_key_57, rd_key_58, rd_key_59]
        }
        set(value) {
            if (value.size < 60) {
                println("value.size = ${value.size}")
                return
            }
            rd_key_0 = value[0]
            rd_key_1 = value[1]
            rd_key_2 = value[2]
            rd_key_3 = value[3]
            rd_key_4 = value[4]
            rd_key_5 = value[5]
            rd_key_6 = value[6]
            rd_key_7 = value[7]
            rd_key_8 = value[8]
            rd_key_9 = value[9] 
            rd_key_10 = value[10] 
            rd_key_11 = value[11] 
            rd_key_12 = value[12] 
            rd_key_13 = value[13] 
            rd_key_14 = value[14] 
            rd_key_15 = value[15] 
            rd_key_16 = value[16]
            rd_key_17 = value[17]
            rd_key_18 = value[18]
            rd_key_19 = value[19]
            rd_key_20 = value[20]
            rd_key_21 = value[21]
            rd_key_22 = value[22]
            rd_key_23 = value[23]
            rd_key_24 = value[24]
            rd_key_25 = value[25]
            rd_key_26 = value[26]
            rd_key_27 = value[27]
            rd_key_28 = value[28]
            rd_key_29 = value[29]
            rd_key_30 = value[30]
            rd_key_31 = value[31]
            rd_key_32 = value[32]
            rd_key_33 = value[33]
            rd_key_34 = value[34]
            rd_key_35 = value[35]
            rd_key_36 = value[36]
            rd_key_37 = value[37]
            rd_key_38 = value[38]
            rd_key_39 = value[39]
            rd_key_40 = value[40]
            rd_key_41 = value[41]
            rd_key_42 = value[42]
            rd_key_43 = value[43]
            rd_key_44 = value[44]
            rd_key_45 = value[45]
            rd_key_46 = value[46]
            rd_key_47 = value[47]
            rd_key_48 = value[48]
            rd_key_49 = value[49]
            rd_key_50 = value[50]
            rd_key_51 = value[51]
            rd_key_52 = value[52]
            rd_key_53 = value[53]
            rd_key_54 = value[54]
            rd_key_55 = value[55]
            rd_key_56 = value[56]
            rd_key_57 = value[57]
            rd_key_58 = value[58]
            rd_key_59 = value[59]
        }
    }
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

public func cjAesSetEncryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(userKey) }
    return unsafe { AES_set_encrypt_key(p1.pointer, bits, key.ptr) }

}

public func cjAesSetDecryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(userKey) }
    return unsafe { AES_set_decrypt_key(p1.pointer, bits, key.ptr) }

}

public func cjAesEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }

    var ret = unsafe { AES_encrypt(p1.pointer, p2.pointer, key.ptr) }
}

public func cjAesDecrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }

    var ret = unsafe { AES_decrypt(p1.pointer, p2.pointer, key.ptr) }
}

public func cjAesEcbEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, enc: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }

    var ret = unsafe { AES_ecb_encrypt(p1.pointer, p2.pointer, key.ptr, enc) }
}

public func cjAesCbcEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, length: Int32, key: AESKEY, ivec: Array<UInt8>, enc: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outside) }
    let p3: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(ivec) }

    var ret = unsafe { AES_cbc_encrypt(p1.pointer, p2.pointer, length, key.ptr, p3.pointer, enc) }
}