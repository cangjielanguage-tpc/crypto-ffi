/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */
package sha512cj
from std import io.*
from std import ffi.c.*

@c
public struct SHA512_CTX {
    var N1: UInt64 = 0
    var Nh: UInt64 = 0
    var num: UInt32 = 0
    var md_len: UInt32 = 0

    var d_0: UInt64 = 0
    var d_1: UInt64 = 0
    var d_2: UInt64 = 0
    var d_3: UInt64 = 0
    var d_4: UInt64 = 0
    var d_5: UInt64 = 0
    var d_6: UInt64 = 0
    var d_7: UInt64 = 0
    var d_8: UInt64 = 0
    var d_9: UInt64 = 0
    var d_10: UInt64 = 0
    var d_11: UInt64 = 0
    var d_12: UInt64 = 0
    var d_13: UInt64 = 0
    var d_14: UInt64 = 0
    var d_15: UInt64 = 0

    var h_0: UInt64 = 0
    var h_1: UInt64 = 0
    var h_2: UInt64 = 0
    var h_3: UInt64 = 0
    var h_4: UInt64 = 0
    var h_5: UInt64 = 0
    var h_6: UInt64 = 0
    var h_7: UInt64 = 0


    public prop var d: Array<UInt64> {
        get() {
            [d_0, d_1, d_2, d_3, d_4, d_5, d_6, d_7, d_8, 
            d_9, d_10, d_11, d_12, d_13, d_14, d_15]
        }
        set(value) {
            if (value.size < 16) {
                println("value.size = ${value.size}")
                return
            }
            d_0 = value[0]
            d_1 = value[1]
            d_2 = value[2]
            d_3 = value[3]
            d_4 = value[4]
            d_5 = value[5]
            d_6 = value[6]
            d_7 = value[7]
            d_8 = value[8]
            d_9 = value[9] 
            d_10 = value[10] 
            d_11 = value[11] 
            d_12 = value[12] 
            d_13 = value[13] 
            d_14 = value[14] 
            d_15 = value[15]
        }
    }

    public prop var h: Array<UInt64> {
        get() {
            [h_0, h_1, h_2, h_3, h_4, h_5, h_6, h_7]
        }
        set(value) {
            if (value.size < 8) {
                println("value.size = ${value.size}")
                return
            }
            h_0 = value[0]
            h_1 = value[1]
            h_2 = value[2]
            h_3 = value[3]
            h_4 = value[4]
            h_5 = value[5]
            h_6 = value[6]
            h_7 = value[7]
        }
    }

    var p_0: UInt8 = 0
    var p_1: UInt8 = 0
    var p_2: UInt8 = 0
    var p_3: UInt8 = 0
    var p_4: UInt8 = 0
    var p_5: UInt8 = 0
    var p_6: UInt8 = 0
    var p_7: UInt8 = 0
    var p_8: UInt8 = 0
    var p_9: UInt8 = 0
    var p_10: UInt8 = 0
    var p_11: UInt8 = 0
    var p_12: UInt8 = 0
    var p_13: UInt8 = 0
    var p_14: UInt8 = 0
    var p_15: UInt8 = 0
    var p_16: UInt8 = 0
    var p_17: UInt8 = 0
    var p_18: UInt8 = 0
    var p_19: UInt8 = 0
    var p_20: UInt8 = 0
    var p_21: UInt8 = 0
    var p_22: UInt8 = 0
    var p_23: UInt8 = 0
    var p_24: UInt8 = 0
    var p_25: UInt8 = 0
    var p_26: UInt8 = 0
    var p_27: UInt8 = 0
    var p_28: UInt8 = 0
    var p_29: UInt8 = 0
    var p_30: UInt8 = 0
    var p_31: UInt8 = 0
    var p_32: UInt8 = 0
    var p_33: UInt8 = 0
    var p_34: UInt8 = 0
    var p_35: UInt8 = 0
    var p_36: UInt8 = 0
    var p_37: UInt8 = 0
    var p_38: UInt8 = 0
    var p_39: UInt8 = 0
    var p_40: UInt8 = 0
    var p_41: UInt8 = 0
    var p_42: UInt8 = 0
    var p_43: UInt8 = 0
    var p_44: UInt8 = 0
    var p_45: UInt8 = 0
    var p_46: UInt8 = 0
    var p_47: UInt8 = 0
    var p_48: UInt8 = 0
    var p_49: UInt8 = 0
    var p_50: UInt8 = 0
    var p_51: UInt8 = 0
    var p_52: UInt8 = 0
    var p_53: UInt8 = 0
    var p_54: UInt8 = 0
    var p_55: UInt8 = 0
    var p_56: UInt8 = 0
    var p_57: UInt8 = 0
    var p_58: UInt8 = 0
    var p_59: UInt8 = 0
    var p_60: UInt8 = 0
    var p_61: UInt8 = 0
    var p_62: UInt8 = 0
    var p_63: UInt8 = 0
    var p_64: UInt8 = 0
    var p_65: UInt8 = 0
    var p_66: UInt8 = 0
    var p_67: UInt8 = 0
    var p_68: UInt8 = 0
    var p_69: UInt8 = 0
    var p_70: UInt8 = 0
    var p_71: UInt8 = 0
    var p_72: UInt8 = 0
    var p_73: UInt8 = 0
    var p_74: UInt8 = 0
    var p_75: UInt8 = 0
    var p_76: UInt8 = 0
    var p_77: UInt8 = 0
    var p_78: UInt8 = 0
    var p_79: UInt8 = 0
    var p_80: UInt8 = 0
    var p_81: UInt8 = 0
    var p_82: UInt8 = 0
    var p_83: UInt8 = 0
    var p_84: UInt8 = 0
    var p_85: UInt8 = 0
    var p_86: UInt8 = 0
    var p_87: UInt8 = 0
    var p_88: UInt8 = 0
    var p_89: UInt8 = 0
    var p_90: UInt8 = 0
    var p_91: UInt8 = 0
    var p_92: UInt8 = 0
    var p_93: UInt8 = 0
    var p_94: UInt8 = 0
    var p_95: UInt8 = 0
    var p_96: UInt8 = 0
    var p_97: UInt8 = 0
    var p_98: UInt8 = 0
    var p_99: UInt8 = 0
    var p_100: UInt8 = 0
    var p_101: UInt8 = 0
    var p_102: UInt8 = 0
    var p_103: UInt8 = 0
    var p_104: UInt8 = 0
    var p_105: UInt8 = 0
    var p_106: UInt8 = 0
    var p_107: UInt8 = 0
    var p_108: UInt8 = 0
    var p_109: UInt8 = 0
    var p_110: UInt8 = 0
    var p_111: UInt8 = 0
    var p_112: UInt8 = 0
    var p_113: UInt8 = 0
    var p_114: UInt8 = 0
    var p_115: UInt8 = 0
    var p_116: UInt8 = 0
    var p_117: UInt8 = 0
    var p_118: UInt8 = 0
    var p_119: UInt8 = 0
    var p_120: UInt8 = 0
    var p_121: UInt8 = 0
    var p_122: UInt8 = 0
    var p_123: UInt8 = 0
    var p_124: UInt8 = 0
    var p_125: UInt8 = 0
    var p_126: UInt8 = 0
    var p_127: UInt8 = 0

    public prop var p: Array<UInt8> {
        get() {
            [
                p_0, p_1, p_2, p_3, p_4, p_5, p_6, p_7, p_8, p_9, p_10, 
                p_11, p_12, p_13, p_14, p_15, p_16, p_17, p_18, p_19, p_20,
                p_21, p_22, p_23, p_24, p_25, p_26, p_27, p_28, p_29, p_30,
                p_31, p_32, p_33, p_34, p_35,p_36, p_37, p_38, p_39, p_40, 
                p_41, p_42, p_43, p_44,p_45, p_46, p_47, p_48, p_49, p_50,
                p_51, p_52, p_53, p_54, p_55, p_56, p_57, p_58, p_59, p_60,
                p_61, p_62, p_63, p_64, p_65, p_66, p_67, p_68, p_69, p_70,
                p_71, p_72, p_73, p_74, p_75, p_76, p_77, p_78, p_79, p_80,
                p_81, p_82, p_83, p_84, p_85, p_86, p_87, p_88, p_89, p_90,
                p_91, p_92, p_93, p_94, p_95, p_96, p_97, p_98, p_99, p_100,
                p_101, p_102,p_103, p_104, p_105, p_106, p_107, p_108, p_109, p_110,
                p_111, p_112, p_113, p_114, p_115, p_116, p_117, p_118, p_119, p_120,
                p_121, p_122, p_123, p_124, p_125, p_126, p_127
            ]
        }
        set(value) {
            if (value.size < 128) {
                println("value.size = ${value.size}")
                return
            }
            p_0 = value[0]
            p_1 = value[1]
            p_2 = value[2]
            p_3 = value[3]
            p_4 = value[4]
            p_5 = value[5]
            p_6 = value[6]
            p_7 = value[7]
            p_8 = value[8]
            p_9 = value[9] 
            p_10 = value[10] 
            p_11 = value[11] 
            p_12 = value[12] 
            p_13 = value[13] 
            p_14 = value[14] 
            p_15 = value[15] 
            p_16 = value[16]
            p_17 = value[17]
            p_18 = value[18]
            p_19 = value[19]
            p_20 = value[20]
            p_21 = value[21]
            p_22 = value[22]
            p_23 = value[23]
            p_24 = value[24]
            p_25 = value[25]
            p_26 = value[26]
            p_27 = value[27]
            p_28 = value[28]
            p_29 = value[29]
            p_30 = value[30]
            p_31 = value[31]
            p_32 = value[32]
            p_33 = value[33]
            p_34 = value[34]
            p_35 = value[35]
            p_36 = value[36]
            p_37 = value[37]
            p_38 = value[38]
            p_39 = value[39]
            p_40 = value[40]
            p_41 = value[41]
            p_42 = value[42]
            p_43 = value[43]
            p_44 = value[44]
            p_45 = value[45]
            p_46 = value[46]
            p_47 = value[47]
            p_48 = value[48]
            p_49 = value[49]
            p_50 = value[50]
            p_51 = value[51]
            p_52 = value[52]
            p_53 = value[53]
            p_54 = value[54]
            p_55 = value[55]
            p_56 = value[56]
            p_57 = value[57]
            p_58 = value[58]
            p_59 = value[59]
            p_60 = value[60]
            p_61 = value[61]
            p_62 = value[62]
            p_63 = value[63]
            p_64 = value[64]
            p_65 = value[65]
            p_66 = value[66]
            p_67 = value[67]
            p_68 = value[68]
            p_69 = value[69]
            p_70 = value[70]
            p_71 = value[71]
            p_72 = value[72]
            p_73 = value[73]
            p_74 = value[74]
            p_75 = value[75]
            p_76 = value[76]
            p_77 = value[77]
            p_78 = value[78]
            p_79 = value[79]
            p_80 = value[80]
            p_81 = value[81]
            p_82 = value[82]
            p_83 = value[83]
            p_84 = value[84]
            p_85 = value[84]
            p_86 = value[86]
            p_87 = value[87]
            p_88 = value[88]
            p_89 = value[89]
            p_90 = value[90]
            p_91 = value[91]
            p_92 = value[92]
            p_93 = value[93]
            p_94 = value[94]
            p_95 = value[95]
            p_96 = value[96]
            p_97 = value[97]
            p_98 = value[98]
            p_99 = value[99]
            p_100 = value[100]
            p_101 = value[101]
            p_102 = value[102]
            p_103 = value[103]
            p_104 = value[104]
            p_105 = value[105]
            p_106 = value[106]
            p_107 = value[107]
            p_108 = value[108]
            p_109 = value[109]
            p_110 = value[110]
            p_111 = value[111]
            p_112 = value[112]
            p_113 = value[113]
            p_114 = value[114]
            p_115 = value[115]
            p_116 = value[116]
            p_117 = value[117]
            p_118 = value[118]
            p_119 = value[119]
            p_120 = value[120]
            p_121 = value[121]
            p_122 = value[122]
            p_123 = value[123]
            p_124 = value[124]
            p_125 = value[125]
            p_126 = value[126]
            p_127 = value[127]
        }
    }
}

foreign func SHA512_Init(c: CPointer<SHA512_CTX>): Int32

foreign func SHA512_Update(c: CPointer<SHA512_CTX>, data: CPointer<UInt8>, len: Int32): Int32

foreign func SHA512_Final(md: CPointer<UInt8>, c: CPointer<SHA512_CTX>): Int32

foreign func SHA512(d: CString, n: Int32, md: CPointer<UInt8>): CString

foreign func malloc(size: UIntNative): CPointer<Unit>

public func cjSha512Update(c: SHA512CTX, data: Array<UInt8>, len: Int32): Int32 {    
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    let ret = unsafe { SHA512_Update(c.ptr, p.pointer, len) }
    unsafe { releaseArrayRawData(p) }

    return ret
}

public func cjSha512Final(md: Array<UInt8>, c: SHA512CTX): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { SHA512_Final(p1.pointer, c.ptr) }
    return ret
}

public func cjSha512(d: String, n: Int32, md: Array<UInt8>): String {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { SHA512(CString(d), n, p.pointer).toString() }
    return ret
}

