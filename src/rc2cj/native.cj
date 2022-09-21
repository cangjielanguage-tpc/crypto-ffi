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
    var data_0: UInt32 = 0
    var data_1: UInt32 = 0
    var data_2: UInt32 = 0
    var data_3: UInt32 = 0
    var data_4: UInt32 = 0
    var data_5: UInt32 = 0
    var data_6: UInt32 = 0
    var data_7: UInt32 = 0
    var data_8: UInt32 = 0
    var data_9: UInt32 = 0
    var data_10: UInt32 = 0
    var data_11: UInt32 = 0
    var data_12: UInt32 = 0
    var data_13: UInt32 = 0
    var data_14: UInt32 = 0
    var data_15: UInt32 = 0
    var data_16: UInt32 = 0
    var data_17: UInt32 = 0
    var data_18: UInt32 = 0
    var data_19: UInt32 = 0
    var data_20: UInt32 = 0
    var data_21: UInt32 = 0
    var data_22: UInt32 = 0
    var data_23: UInt32 = 0
    var data_24: UInt32 = 0
    var data_25: UInt32 = 0
    var data_26: UInt32 = 0
    var data_27: UInt32 = 0
    var data_28: UInt32 = 0
    var data_29: UInt32 = 0
    var data_30: UInt32 = 0
    var data_31: UInt32 = 0
    var data_32: UInt32 = 0
    var data_33: UInt32 = 0
    var data_34: UInt32 = 0
    var data_35: UInt32 = 0
    var data_36: UInt32 = 0
    var data_37: UInt32 = 0
    var data_38: UInt32 = 0
    var data_39: UInt32 = 0
    var data_40: UInt32 = 0
    var data_41: UInt32 = 0
    var data_42: UInt32 = 0
    var data_43: UInt32 = 0
    var data_44: UInt32 = 0
    var data_45: UInt32 = 0
    var data_46: UInt32 = 0
    var data_47: UInt32 = 0
    var data_48: UInt32 = 0
    var data_49: UInt32 = 0
    var data_50: UInt32 = 0
    var data_51: UInt32 = 0
    var data_52: UInt32 = 0
    var data_53: UInt32 = 0
    var data_54: UInt32 = 0
    var data_55: UInt32 = 0
    var data_56: UInt32 = 0
    var data_57: UInt32 = 0
    var data_58: UInt32 = 0
    var data_59: UInt32 = 0
    var data_60: UInt32 = 0
    var data_61: UInt32 = 0
    var data_62: UInt32 = 0
    var data_63: UInt32 = 0


    public prop var data: Array<UInt32> {
        get() {
            [data_0, data_1, data_2, data_3, data_4, data_5, data_6, data_7, data_8, 
            data_9, data_10, data_11, data_12, data_13, data_14, data_15, data_16, data_17,
            data_18, data_19, data_20, data_21, data_22, data_23, data_24, data_25, data_26,
            data_27, data_28, data_29, data_30, data_31, data_32, data_33, data_34, data_35,
            data_36, data_37, data_38, data_39, data_40, data_41, data_42, data_43, data_44,
            data_45, data_46, data_47, data_48, data_49, data_50, data_51, data_52, data_53,
            data_54, data_55, data_56, data_57, data_58, data_59, data_60, data_61, data_62,
            data_63]
        }
        set(value) {
            if (value.size < 64) {
                println("value.size = ${value.size}")
                return
            }
            data_0 = value[0]
            data_1 = value[1]
            data_2 = value[2]
            data_3 = value[3]
            data_4 = value[4]
            data_5 = value[5]
            data_6 = value[6]
            data_7 = value[7]
            data_8 = value[8]
            data_9 = value[9] 
            data_10 = value[10] 
            data_11 = value[11] 
            data_12 = value[12] 
            data_13 = value[13] 
            data_14 = value[14] 
            data_15 = value[15] 
            data_16 = value[16]
            data_17 = value[17]
            data_18 = value[18]
            data_19 = value[19]
            data_20 = value[20]
            data_21 = value[21]
            data_22 = value[22]
            data_23 = value[23]
            data_24 = value[24]
            data_25 = value[25]
            data_26 = value[26]
            data_27 = value[27]
            data_28 = value[28]
            data_29 = value[29]
            data_30 = value[30]
            data_31 = value[31]
            data_32 = value[32]
            data_33 = value[33]
            data_34 = value[34]
            data_35 = value[35]
            data_36 = value[36]
            data_37 = value[37]
            data_38 = value[38]
            data_39 = value[39]
            data_40 = value[40]
            data_41 = value[41]
            data_42 = value[42]
            data_43 = value[43]
            data_44 = value[44]
            data_45 = value[45]
            data_46 = value[46]
            data_47 = value[47]
            data_48 = value[48]
            data_49 = value[49]
            data_50 = value[50]
            data_51 = value[51]
            data_52 = value[52]
            data_53 = value[53]
            data_54 = value[54]
            data_55 = value[55]
            data_56 = value[56]
            data_57 = value[57]
            data_58 = value[58]
            data_59 = value[59]
            data_60 = value[60]
            data_61 = value[61]
            data_62 = value[62]
            data_63 = value[63]
        }
    }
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

}

public func cjRc2EcbEncrypt(inside: Array<UInt8>, out: Array<UInt8>, key: RC2KEY, enc: Int32): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(inside) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(out) }

    var ret = unsafe { RC2_ecb_encrypt(p1.pointer, p2.pointer, key.rc2ptr, enc) }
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
}