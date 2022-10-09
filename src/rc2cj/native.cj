/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */
package rc2cj
from std import io.*
from std import ffi.c.*

@c
public struct RC2_KEY {
    var rc2_data_0: UInt32 = 0
    var rc2_data_1: UInt32 = 0
    var rc2_data_2: UInt32 = 0
    var rc2_data_3: UInt32 = 0
    var rc2_data_4: UInt32 = 0
    var rc2_data_5: UInt32 = 0
    var rc2_data_6: UInt32 = 0
    var rc2_data_7: UInt32 = 0
    var rc2_data_8: UInt32 = 0
    var rc2_data_9: UInt32 = 0
    var rc2_data_10: UInt32 = 0
    var rc2_data_11: UInt32 = 0
    var rc2_data_12: UInt32 = 0
    var rc2_data_13: UInt32 = 0
    var rc2_data_14: UInt32 = 0
    var rc2_data_15: UInt32 = 0
    var rc2_data_16: UInt32 = 0
    var rc2_data_17: UInt32 = 0
    var rc2_data_18: UInt32 = 0
    var rc2_data_19: UInt32 = 0
    var rc2_data_20: UInt32 = 0
    var rc2_data_21: UInt32 = 0
    var rc2_data_22: UInt32 = 0
    var rc2_data_23: UInt32 = 0
    var rc2_data_24: UInt32 = 0
    var rc2_data_25: UInt32 = 0
    var rc2_data_26: UInt32 = 0
    var rc2_data_27: UInt32 = 0
    var rc2_data_28: UInt32 = 0
    var rc2_data_29: UInt32 = 0
    var rc2_data_30: UInt32 = 0
    var rc2_data_31: UInt32 = 0
    var rc2_data_32: UInt32 = 0
    var rc2_data_33: UInt32 = 0
    var rc2_data_34: UInt32 = 0
    var rc2_data_35: UInt32 = 0
    var rc2_data_36: UInt32 = 0
    var rc2_data_37: UInt32 = 0
    var rc2_data_38: UInt32 = 0
    var rc2_data_39: UInt32 = 0
    var rc2_data_40: UInt32 = 0
    var rc2_data_41: UInt32 = 0
    var rc2_data_42: UInt32 = 0
    var rc2_data_43: UInt32 = 0
    var rc2_data_44: UInt32 = 0
    var rc2_data_45: UInt32 = 0
    var rc2_data_46: UInt32 = 0
    var rc2_data_47: UInt32 = 0
    var rc2_data_48: UInt32 = 0
    var rc2_data_49: UInt32 = 0
    var rc2_data_50: UInt32 = 0
    var rc2_data_51: UInt32 = 0
    var rc2_data_52: UInt32 = 0
    var rc2_data_53: UInt32 = 0
    var rc2_data_54: UInt32 = 0
    var rc2_data_55: UInt32 = 0
    var rc2_data_56: UInt32 = 0
    var rc2_data_57: UInt32 = 0
    var rc2_data_58: UInt32 = 0
    var rc2_data_59: UInt32 = 0
    var rc2_data_60: UInt32 = 0
    var rc2_data_61: UInt32 = 0
    var rc2_data_62: UInt32 = 0
    var rc2_data_63: UInt32 = 0
}

foreign func RC2_set_key(key: CPointer<RC2_KEY>, len: Int32, data: CPointer<UInt8>, bits: Int32): CPointer<Unit>

foreign func RC2_ecb_encrypt(`in`: CPointer<UInt8>, out: CPointer<UInt8>, key: CPointer<RC2_KEY>, enc: Int32): CPointer<Unit>

foreign func RC2_encrypt(data: UInt64, key: CPointer<RC2_KEY>): CPointer<Unit>

foreign func RC2_decrypt(data: UInt64, key: CPointer<RC2_KEY>): CPointer<Unit>

foreign func RC2_cbc_encrypt(`in`: CPointer<UInt8>, out: CPointer<UInt8>, length: Int64, ks: CPointer<RC2_KEY>, iv: CPointer<UInt8>, enc: Int32): CPointer<Unit>

foreign func RC2_cfb64_encrypt(`in`: CPointer<UInt8>, out: CPointer<UInt8>, length: Int64, schedule: CPointer<RC2_KEY>, ivec: CPointer<UInt8>, num: CPointer<Int32>, enc: Int32): CPointer<Unit>

foreign func RC2_ofb64_encrypt(`in`: CPointer<UInt8>, out: CPointer<UInt8>, length: Int64, schedule: CPointer<RC2_KEY>, ivec: CPointer<UInt8>, num: CPointer<Int32>): CPointer<Unit>

foreign func malloc(size: UIntNative): CPointer<Unit>

foreign func free(p: CPointer<Int32>): Unit

public func cjRc2SetKey(key: RC2KEY, len: Int32, data: Array<UInt8>, bits: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    var ret = unsafe { RC2_set_key(key.rc2ptr, len, p1.pointer, bits) }
    unsafe { releaseArrayRawData(p1) }
}

public func cjRc2EcbEncrypt(inside: Array<UInt8>, out: Array<UInt8>, key: RC2KEY, enc: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(out) }

    var ret = unsafe { RC2_ecb_encrypt(p1.pointer, p2.pointer, key.rc2ptr, enc) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
}

public func cjRc2Encrypt(data: UInt64, key: RC2KEY): Unit {
    var ret = unsafe { RC2_encrypt(data, key.rc2ptr) }
}

public func cjRc2Decrypt(data: UInt64, key: RC2KEY): Unit {
    var ret = unsafe { RC2_decrypt(data, key.rc2ptr) }
}

public func cjRc2CbcEncrypt(inside: Array<UInt8>, out: Array<UInt8>, length: Int64, ks: RC2KEY, iv: Array<UInt8>, enc: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(out) }
    let p3: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(iv) }
    
    var ret = unsafe { RC2_cbc_encrypt(p1.pointer, p2.pointer, length, ks.rc2ptr, p3.pointer, enc) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    unsafe { releaseArrayRawData(p3) }
}

public func cjRc2Cfb64Encrypt(inside: Array<UInt8>, out: Array<UInt8>, length: Int64, schedule: RC2KEY, ivec: Array<UInt8>, num: Int32, enc: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(out) }
    let p3: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(ivec) }

    let ptr = unsafe { malloc(120) }
    let p4 = unsafe {CPointer<Int32>(ptr)}

    unsafe { p4.write(num)}

    var ret = unsafe { RC2_cfb64_encrypt(p1.pointer, p2.pointer, length, schedule.rc2ptr, p3.pointer, p4, enc) }
    unsafe { free(p4) } 
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    unsafe { releaseArrayRawData(p3) }

}

public func cjRc2Ofb64Encrypt(inside: Array<UInt8>, out: Array<UInt8>, length: Int64, schedule: RC2KEY, ivec: Array<UInt8>, num: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(out) }
    let p3: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(ivec) }

    let ptr = unsafe { malloc(120) }
    let p4 = unsafe {CPointer<Int32>(ptr)}

    unsafe { p4.write(num)}

    var ret = unsafe { RC2_ofb64_encrypt(p1.pointer, p2.pointer, length, schedule.rc2ptr, p3.pointer, p4) }
    unsafe { free(p4) } 
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
    unsafe { releaseArrayRawData(p3) }

}