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


    public prop var data: Array<UInt32> {
        get() {
            [rc2_data_0, rc2_data_1, rc2_data_2, rc2_data_3, rc2_data_4, rc2_data_5, rc2_data_6, rc2_data_7, rc2_data_8, 
            rc2_data_9, rc2_data_10, rc2_data_11, rc2_data_12, rc2_data_13, rc2_data_14, rc2_data_15, rc2_data_16, rc2_data_17,
            rc2_data_18, rc2_data_19, rc2_data_20, rc2_data_21, rc2_data_22, rc2_data_23, rc2_data_24, rc2_data_25, rc2_data_26,
            rc2_data_27, rc2_data_28, rc2_data_29, rc2_data_30, rc2_data_31, rc2_data_32, rc2_data_33, rc2_data_34, rc2_data_35,
            rc2_data_36, rc2_data_37, rc2_data_38, rc2_data_39, rc2_data_40, rc2_data_41, rc2_data_42, rc2_data_43, rc2_data_44,
            rc2_data_45, rc2_data_46, rc2_data_47, rc2_data_48, rc2_data_49, rc2_data_50, rc2_data_51, rc2_data_52, rc2_data_53,
            rc2_data_54, rc2_data_55, rc2_data_56, rc2_data_57, rc2_data_58, rc2_data_59, rc2_data_60, rc2_data_61, rc2_data_62,
            rc2_data_63]
        }
        set(value) {
            if (value.size < 64) {
                println("value.size = ${value.size}")
                return
            }
            rc2_data_0 = value[0]
            rc2_data_1 = value[1]
            rc2_data_2 = value[2]
            rc2_data_3 = value[3]
            rc2_data_4 = value[4]
            rc2_data_5 = value[5]
            rc2_data_6 = value[6]
            rc2_data_7 = value[7]
            rc2_data_8 = value[8]
            rc2_data_9 = value[9] 
            rc2_data_10 = value[10] 
            rc2_data_11 = value[11] 
            rc2_data_12 = value[12] 
            rc2_data_13 = value[13] 
            rc2_data_14 = value[14] 
            rc2_data_15 = value[15] 
            rc2_data_16 = value[16]
            rc2_data_17 = value[17]
            rc2_data_18 = value[18]
            rc2_data_19 = value[19]
            rc2_data_20 = value[20]
            rc2_data_21 = value[21]
            rc2_data_22 = value[22]
            rc2_data_23 = value[23]
            rc2_data_24 = value[24]
            rc2_data_25 = value[25]
            rc2_data_26 = value[26]
            rc2_data_27 = value[27]
            rc2_data_28 = value[28]
            rc2_data_29 = value[29]
            rc2_data_30 = value[30]
            rc2_data_31 = value[31]
            rc2_data_32 = value[32]
            rc2_data_33 = value[33]
            rc2_data_34 = value[34]
            rc2_data_35 = value[35]
            rc2_data_36 = value[36]
            rc2_data_37 = value[37]
            rc2_data_38 = value[38]
            rc2_data_39 = value[39]
            rc2_data_40 = value[40]
            rc2_data_41 = value[41]
            rc2_data_42 = value[42]
            rc2_data_43 = value[43]
            rc2_data_44 = value[44]
            rc2_data_45 = value[45]
            rc2_data_46 = value[46]
            rc2_data_47 = value[47]
            rc2_data_48 = value[48]
            rc2_data_49 = value[49]
            rc2_data_50 = value[50]
            rc2_data_51 = value[51]
            rc2_data_52 = value[52]
            rc2_data_53 = value[53]
            rc2_data_54 = value[54]
            rc2_data_55 = value[55]
            rc2_data_56 = value[56]
            rc2_data_57 = value[57]
            rc2_data_58 = value[58]
            rc2_data_59 = value[59]
            rc2_data_60 = value[60]
            rc2_data_61 = value[61]
            rc2_data_62 = value[62]
            rc2_data_63 = value[63]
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