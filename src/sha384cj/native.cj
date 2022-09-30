/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */
package sha384cj
from std import io.*
from std import ffi.c.*

@c
public struct SHA512_CTX {
    var N1: UInt64 = 0
    var Nh: UInt64 = 0
    var num: UInt32 = 0
    var md_len: UInt32 = 0

    var sha384_d_0: UInt64 = 0
    var sha384_d_1: UInt64 = 0
    var sha384_d_2: UInt64 = 0
    var sha384_d_3: UInt64 = 0
    var sha384_d_4: UInt64 = 0
    var sha384_d_5: UInt64 = 0
    var sha384_d_6: UInt64 = 0
    var sha384_d_7: UInt64 = 0
    var sha384_d_8: UInt64 = 0
    var sha384_d_9: UInt64 = 0
    var sha384_d_10: UInt64 = 0
    var sha384_d_11: UInt64 = 0
    var sha384_d_12: UInt64 = 0
    var sha384_d_13: UInt64 = 0
    var sha384_d_14: UInt64 = 0
    var sha384_d_15: UInt64 = 0

    var sha384_h_0: UInt64 = 0
    var sha384_h_1: UInt64 = 0
    var sha384_h_2: UInt64 = 0
    var sha384_h_3: UInt64 = 0
    var sha384_h_4: UInt64 = 0
    var sha384_h_5: UInt64 = 0
    var sha384_h_6: UInt64 = 0
    var sha384_h_7: UInt64 = 0


    public prop var d: Array<UInt64> {
        get() {
            [sha384_d_0, sha384_d_1, sha384_d_2, sha384_d_3, sha384_d_4, sha384_d_5, sha384_d_6, sha384_d_7, sha384_d_8, 
            sha384_d_9, sha384_d_10, sha384_d_11, sha384_d_12, sha384_d_13, sha384_d_14, sha384_d_15]
        }
        set(value) {
            if (value.size < 16) {
                println("value.size = ${value.size}")
                return
            }
            sha384_d_0 = value[0]
            sha384_d_1 = value[1]
            sha384_d_2 = value[2]
            sha384_d_3 = value[3]
            sha384_d_4 = value[4]
            sha384_d_5 = value[5]
            sha384_d_6 = value[6]
            sha384_d_7 = value[7]
            sha384_d_8 = value[8]
            sha384_d_9 = value[9] 
            sha384_d_10 = value[10] 
            sha384_d_11 = value[11] 
            sha384_d_12 = value[12] 
            sha384_d_13 = value[13] 
            sha384_d_14 = value[14] 
            sha384_d_15 = value[15]
        }
    }

    public prop var h: Array<UInt64> {
        get() {
            [sha384_h_0, sha384_h_1, sha384_h_2, sha384_h_3, sha384_h_4, sha384_h_5, sha384_h_6, sha384_h_7]
        }
        set(value) {
            if (value.size < 8) {
                println("value.size = ${value.size}")
                return
            }
            sha384_h_0 = value[0]
            sha384_h_1 = value[1]
            sha384_h_2 = value[2]
            sha384_h_3 = value[3]
            sha384_h_4 = value[4]
            sha384_h_5 = value[5]
            sha384_h_6 = value[6]
            sha384_h_7 = value[7]
        }
    }

    var sha384_p_0: UInt8 = 0
    var sha384_p_1: UInt8 = 0
    var sha384_p_2: UInt8 = 0
    var sha384_p_3: UInt8 = 0
    var sha384_p_4: UInt8 = 0
    var sha384_p_5: UInt8 = 0
    var sha384_p_6: UInt8 = 0
    var sha384_p_7: UInt8 = 0
    var sha384_p_8: UInt8 = 0
    var sha384_p_9: UInt8 = 0
    var sha384_p_10: UInt8 = 0
    var sha384_p_11: UInt8 = 0
    var sha384_p_12: UInt8 = 0
    var sha384_p_13: UInt8 = 0
    var sha384_p_14: UInt8 = 0
    var sha384_p_15: UInt8 = 0
    var sha384_p_16: UInt8 = 0
    var sha384_p_17: UInt8 = 0
    var sha384_p_18: UInt8 = 0
    var sha384_p_19: UInt8 = 0
    var sha384_p_20: UInt8 = 0
    var sha384_p_21: UInt8 = 0
    var sha384_p_22: UInt8 = 0
    var sha384_p_23: UInt8 = 0
    var sha384_p_24: UInt8 = 0
    var sha384_p_25: UInt8 = 0
    var sha384_p_26: UInt8 = 0
    var sha384_p_27: UInt8 = 0
    var sha384_p_28: UInt8 = 0
    var sha384_p_29: UInt8 = 0
    var sha384_p_30: UInt8 = 0
    var sha384_p_31: UInt8 = 0
    var sha384_p_32: UInt8 = 0
    var sha384_p_33: UInt8 = 0
    var sha384_p_34: UInt8 = 0
    var sha384_p_35: UInt8 = 0
    var sha384_p_36: UInt8 = 0
    var sha384_p_37: UInt8 = 0
    var sha384_p_38: UInt8 = 0
    var sha384_p_39: UInt8 = 0
    var sha384_p_40: UInt8 = 0
    var sha384_p_41: UInt8 = 0
    var sha384_p_42: UInt8 = 0
    var sha384_p_43: UInt8 = 0
    var sha384_p_44: UInt8 = 0
    var sha384_p_45: UInt8 = 0
    var sha384_p_46: UInt8 = 0
    var sha384_p_47: UInt8 = 0
    var sha384_p_48: UInt8 = 0
    var sha384_p_49: UInt8 = 0
    var sha384_p_50: UInt8 = 0
    var sha384_p_51: UInt8 = 0
    var sha384_p_52: UInt8 = 0
    var sha384_p_53: UInt8 = 0
    var sha384_p_54: UInt8 = 0
    var sha384_p_55: UInt8 = 0
    var sha384_p_56: UInt8 = 0
    var sha384_p_57: UInt8 = 0
    var sha384_p_58: UInt8 = 0
    var sha384_p_59: UInt8 = 0
    var sha384_p_60: UInt8 = 0
    var sha384_p_61: UInt8 = 0
    var sha384_p_62: UInt8 = 0
    var sha384_p_63: UInt8 = 0
    var sha384_p_64: UInt8 = 0
    var sha384_p_65: UInt8 = 0
    var sha384_p_66: UInt8 = 0
    var sha384_p_67: UInt8 = 0
    var sha384_p_68: UInt8 = 0
    var sha384_p_69: UInt8 = 0
    var sha384_p_70: UInt8 = 0
    var sha384_p_71: UInt8 = 0
    var sha384_p_72: UInt8 = 0
    var sha384_p_73: UInt8 = 0
    var sha384_p_74: UInt8 = 0
    var sha384_p_75: UInt8 = 0
    var sha384_p_76: UInt8 = 0
    var sha384_p_77: UInt8 = 0
    var sha384_p_78: UInt8 = 0
    var sha384_p_79: UInt8 = 0
    var sha384_p_80: UInt8 = 0
    var sha384_p_81: UInt8 = 0
    var sha384_p_82: UInt8 = 0
    var sha384_p_83: UInt8 = 0
    var sha384_p_84: UInt8 = 0
    var sha384_p_85: UInt8 = 0
    var sha384_p_86: UInt8 = 0
    var sha384_p_87: UInt8 = 0
    var sha384_p_88: UInt8 = 0
    var sha384_p_89: UInt8 = 0
    var sha384_p_90: UInt8 = 0
    var sha384_p_91: UInt8 = 0
    var sha384_p_92: UInt8 = 0
    var sha384_p_93: UInt8 = 0
    var sha384_p_94: UInt8 = 0
    var sha384_p_95: UInt8 = 0
    var sha384_p_96: UInt8 = 0
    var sha384_p_97: UInt8 = 0
    var sha384_p_98: UInt8 = 0
    var sha384_p_99: UInt8 = 0
    var sha384_p_100: UInt8 = 0
    var sha384_p_101: UInt8 = 0
    var sha384_p_102: UInt8 = 0
    var sha384_p_103: UInt8 = 0
    var sha384_p_104: UInt8 = 0
    var sha384_p_105: UInt8 = 0
    var sha384_p_106: UInt8 = 0
    var sha384_p_107: UInt8 = 0
    var sha384_p_108: UInt8 = 0
    var sha384_p_109: UInt8 = 0
    var sha384_p_110: UInt8 = 0
    var sha384_p_111: UInt8 = 0
    var sha384_p_112: UInt8 = 0
    var sha384_p_113: UInt8 = 0
    var sha384_p_114: UInt8 = 0
    var sha384_p_115: UInt8 = 0
    var sha384_p_116: UInt8 = 0
    var sha384_p_117: UInt8 = 0
    var sha384_p_118: UInt8 = 0
    var sha384_p_119: UInt8 = 0
    var sha384_p_120: UInt8 = 0
    var sha384_p_121: UInt8 = 0
    var sha384_p_122: UInt8 = 0
    var sha384_p_123: UInt8 = 0
    var sha384_p_124: UInt8 = 0
    var sha384_p_125: UInt8 = 0
    var sha384_p_126: UInt8 = 0
    var sha384_p_127: UInt8 = 0

    public prop var p: Array<UInt8> {
        get() {
            [
                sha384_p_0, sha384_p_1, sha384_p_2, sha384_p_3, sha384_p_4, sha384_p_5, sha384_p_6, sha384_p_7, sha384_p_8, sha384_p_9, sha384_p_10, 
                sha384_p_11, sha384_p_12, sha384_p_13, sha384_p_14, sha384_p_15, sha384_p_16, sha384_p_17, sha384_p_18, sha384_p_19, sha384_p_20,
                sha384_p_21, sha384_p_22, sha384_p_23, sha384_p_24, sha384_p_25, sha384_p_26, sha384_p_27, sha384_p_28, sha384_p_29, sha384_p_30,
                sha384_p_31, sha384_p_32, sha384_p_33, sha384_p_34, sha384_p_35,sha384_p_36, sha384_p_37, sha384_p_38, sha384_p_39, sha384_p_40, 
                sha384_p_41, sha384_p_42, sha384_p_43, sha384_p_44,sha384_p_45, sha384_p_46, sha384_p_47, sha384_p_48, sha384_p_49, sha384_p_50,
                sha384_p_51, sha384_p_52, sha384_p_53, sha384_p_54, sha384_p_55, sha384_p_56, sha384_p_57, sha384_p_58, sha384_p_59, sha384_p_60,
                sha384_p_61, sha384_p_62, sha384_p_63, sha384_p_64, sha384_p_65, sha384_p_66, sha384_p_67, sha384_p_68, sha384_p_69, sha384_p_70,
                sha384_p_71, sha384_p_72, sha384_p_73, sha384_p_74, sha384_p_75, sha384_p_76, sha384_p_77, sha384_p_78, sha384_p_79, sha384_p_80,
                sha384_p_81, sha384_p_82, sha384_p_83, sha384_p_84, sha384_p_85, sha384_p_86, sha384_p_87, sha384_p_88, sha384_p_89, sha384_p_90,
                sha384_p_91, sha384_p_92, sha384_p_93, sha384_p_94, sha384_p_95, sha384_p_96, sha384_p_97, sha384_p_98, sha384_p_99, sha384_p_100,
                sha384_p_101, sha384_p_102,sha384_p_103, sha384_p_104, sha384_p_105, sha384_p_106, sha384_p_107, sha384_p_108, sha384_p_109, sha384_p_110,
                sha384_p_111, sha384_p_112, sha384_p_113, sha384_p_114, sha384_p_115, sha384_p_116, sha384_p_117, sha384_p_118, sha384_p_119, sha384_p_120,
                sha384_p_121, sha384_p_122, sha384_p_123, sha384_p_124, sha384_p_125, sha384_p_126, sha384_p_127
            ]
        }
        set(value) {
            if (value.size < 128) {
                println("value.size = ${value.size}")
                return
            }
            sha384_p_0 = value[0]
            sha384_p_1 = value[1]
            sha384_p_2 = value[2]
            sha384_p_3 = value[3]
            sha384_p_4 = value[4]
            sha384_p_5 = value[5]
            sha384_p_6 = value[6]
            sha384_p_7 = value[7]
            sha384_p_8 = value[8]
            sha384_p_9 = value[9] 
            sha384_p_10 = value[10] 
            sha384_p_11 = value[11] 
            sha384_p_12 = value[12] 
            sha384_p_13 = value[13] 
            sha384_p_14 = value[14] 
            sha384_p_15 = value[15] 
            sha384_p_16 = value[16]
            sha384_p_17 = value[17]
            sha384_p_18 = value[18]
            sha384_p_19 = value[19]
            sha384_p_20 = value[20]
            sha384_p_21 = value[21]
            sha384_p_22 = value[22]
            sha384_p_23 = value[23]
            sha384_p_24 = value[24]
            sha384_p_25 = value[25]
            sha384_p_26 = value[26]
            sha384_p_27 = value[27]
            sha384_p_28 = value[28]
            sha384_p_29 = value[29]
            sha384_p_30 = value[30]
            sha384_p_31 = value[31]
            sha384_p_32 = value[32]
            sha384_p_33 = value[33]
            sha384_p_34 = value[34]
            sha384_p_35 = value[35]
            sha384_p_36 = value[36]
            sha384_p_37 = value[37]
            sha384_p_38 = value[38]
            sha384_p_39 = value[39]
            sha384_p_40 = value[40]
            sha384_p_41 = value[41]
            sha384_p_42 = value[42]
            sha384_p_43 = value[43]
            sha384_p_44 = value[44]
            sha384_p_45 = value[45]
            sha384_p_46 = value[46]
            sha384_p_47 = value[47]
            sha384_p_48 = value[48]
            sha384_p_49 = value[49]
            sha384_p_50 = value[50]
            sha384_p_51 = value[51]
            sha384_p_52 = value[52]
            sha384_p_53 = value[53]
            sha384_p_54 = value[54]
            sha384_p_55 = value[55]
            sha384_p_56 = value[56]
            sha384_p_57 = value[57]
            sha384_p_58 = value[58]
            sha384_p_59 = value[59]
            sha384_p_60 = value[60]
            sha384_p_61 = value[61]
            sha384_p_62 = value[62]
            sha384_p_63 = value[63]
            sha384_p_64 = value[64]
            sha384_p_65 = value[65]
            sha384_p_66 = value[66]
            sha384_p_67 = value[67]
            sha384_p_68 = value[68]
            sha384_p_69 = value[69]
            sha384_p_70 = value[70]
            sha384_p_71 = value[71]
            sha384_p_72 = value[72]
            sha384_p_73 = value[73]
            sha384_p_74 = value[74]
            sha384_p_75 = value[75]
            sha384_p_76 = value[76]
            sha384_p_77 = value[77]
            sha384_p_78 = value[78]
            sha384_p_79 = value[79]
            sha384_p_80 = value[80]
            sha384_p_81 = value[81]
            sha384_p_82 = value[82]
            sha384_p_83 = value[83]
            sha384_p_84 = value[84]
            sha384_p_85 = value[84]
            sha384_p_86 = value[86]
            sha384_p_87 = value[87]
            sha384_p_88 = value[88]
            sha384_p_89 = value[89]
            sha384_p_90 = value[90]
            sha384_p_91 = value[91]
            sha384_p_92 = value[92]
            sha384_p_93 = value[93]
            sha384_p_94 = value[94]
            sha384_p_95 = value[95]
            sha384_p_96 = value[96]
            sha384_p_97 = value[97]
            sha384_p_98 = value[98]
            sha384_p_99 = value[99]
            sha384_p_100 = value[100]
            sha384_p_101 = value[101]
            sha384_p_102 = value[102]
            sha384_p_103 = value[103]
            sha384_p_104 = value[104]
            sha384_p_105 = value[105]
            sha384_p_106 = value[106]
            sha384_p_107 = value[107]
            sha384_p_108 = value[108]
            sha384_p_109 = value[109]
            sha384_p_110 = value[110]
            sha384_p_111 = value[111]
            sha384_p_112 = value[112]
            sha384_p_113 = value[113]
            sha384_p_114 = value[114]
            sha384_p_115 = value[115]
            sha384_p_116 = value[116]
            sha384_p_117 = value[117]
            sha384_p_118 = value[118]
            sha384_p_119 = value[119]
            sha384_p_120 = value[120]
            sha384_p_121 = value[121]
            sha384_p_122 = value[122]
            sha384_p_123 = value[123]
            sha384_p_124 = value[124]
            sha384_p_125 = value[125]
            sha384_p_126 = value[126]
            sha384_p_127 = value[127]
        }
    }
}

foreign func SHA384_Init(c: CPointer<SHA512_CTX>): Int32

foreign func SHA384_Update(c: CPointer<SHA512_CTX>, data: CPointer<UInt8>, len: Int32): Int32

foreign func SHA384_Final(md: CPointer<UInt8>, c: CPointer<SHA512_CTX>): Int32

foreign func SHA384(d: CString, n: Int32, md: CPointer<UInt8>): CString

foreign func malloc(size: UIntNative): CPointer<Unit>

public func cjSha384Update(c: SHA384CTX, data: Array<UInt8>, len: Int32): Int32 {    
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    let ret = unsafe { SHA384_Update(c.ptr, p.pointer, len) }
    unsafe { releaseArrayRawData(p) }

    return ret
}

public func cjSha384Final(md: Array<UInt8>, c: SHA384CTX): Int32 {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { SHA384_Final(p1.pointer, c.ptr) }
    return ret
}

public func cjSha384(d: String, n: Int32, md: Array<UInt8>): String {
    let p: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(md) }
    var ret = unsafe { SHA384(CString(d), n, p.pointer).toString() }
    return ret
}

