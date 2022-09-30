/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * This file is about Interoperate with c language
 */
package rc4cj
from std import io.*
from std import ffi.c.*

@c
public struct RC4_KEY {
    var x: Int32 = 0
    var y: Int32 = 0
    var rc4_data_0: UInt32 = 0
    var rc4_data_1: UInt32 = 0
    var rc4_data_2: UInt32 = 0
    var rc4_data_3: UInt32 = 0
    var rc4_data_4: UInt32 = 0
    var rc4_data_5: UInt32 = 0
    var rc4_data_6: UInt32 = 0
    var rc4_data_7: UInt32 = 0
    var rc4_data_8: UInt32 = 0
    var rc4_data_9: UInt32 = 0
    var rc4_data_10: UInt32 = 0
    var rc4_data_11: UInt32 = 0
    var rc4_data_12: UInt32 = 0
    var rc4_data_13: UInt32 = 0
    var rc4_data_14: UInt32 = 0
    var rc4_data_15: UInt32 = 0
    var rc4_data_16: UInt32 = 0
    var rc4_data_17: UInt32 = 0
    var rc4_data_18: UInt32 = 0
    var rc4_data_19: UInt32 = 0
    var rc4_data_20: UInt32 = 0
    var rc4_data_21: UInt32 = 0
    var rc4_data_22: UInt32 = 0
    var rc4_data_23: UInt32 = 0
    var rc4_data_24: UInt32 = 0
    var rc4_data_25: UInt32 = 0
    var rc4_data_26: UInt32 = 0
    var rc4_data_27: UInt32 = 0
    var rc4_data_28: UInt32 = 0
    var rc4_data_29: UInt32 = 0
    var rc4_data_30: UInt32 = 0
    var rc4_data_31: UInt32 = 0
    var rc4_data_32: UInt32 = 0
    var rc4_data_33: UInt32 = 0
    var rc4_data_34: UInt32 = 0
    var rc4_data_35: UInt32 = 0
    var rc4_data_36: UInt32 = 0
    var rc4_data_37: UInt32 = 0
    var rc4_data_38: UInt32 = 0
    var rc4_data_39: UInt32 = 0
    var rc4_data_40: UInt32 = 0
    var rc4_data_41: UInt32 = 0
    var rc4_data_42: UInt32 = 0
    var rc4_data_43: UInt32 = 0
    var rc4_data_44: UInt32 = 0
    var rc4_data_45: UInt32 = 0
    var rc4_data_46: UInt32 = 0
    var rc4_data_47: UInt32 = 0
    var rc4_data_48: UInt32 = 0
    var rc4_data_49: UInt32 = 0
    var rc4_data_50: UInt32 = 0
    var rc4_data_51: UInt32 = 0
    var rc4_data_52: UInt32 = 0
    var rc4_data_53: UInt32 = 0
    var rc4_data_54: UInt32 = 0
    var rc4_data_55: UInt32 = 0
    var rc4_data_56: UInt32 = 0
    var rc4_data_57: UInt32 = 0
    var rc4_data_58: UInt32 = 0
    var rc4_data_59: UInt32 = 0
    var rc4_data_60: UInt32 = 0
    var rc4_data_61: UInt32 = 0
    var rc4_data_62: UInt32 = 0
    var rc4_data_63: UInt32 = 0
    var rc4_data_64: UInt32 = 0
    var rc4_data_65: UInt32 = 0
    var rc4_data_66: UInt32 = 0
    var rc4_data_67: UInt32 = 0
    var rc4_data_68: UInt32 = 0
    var rc4_data_69: UInt32 = 0
    var rc4_data_70: UInt32 = 0
    var rc4_data_71: UInt32 = 0
    var rc4_data_72: UInt32 = 0
    var rc4_data_73: UInt32 = 0
    var rc4_data_74: UInt32 = 0
    var rc4_data_75: UInt32 = 0
    var rc4_data_76: UInt32 = 0
    var rc4_data_77: UInt32 = 0
    var rc4_data_78: UInt32 = 0
    var rc4_data_79: UInt32 = 0
    var rc4_data_80: UInt32 = 0
    var rc4_data_81: UInt32 = 0
    var rc4_data_82: UInt32 = 0
    var rc4_data_83: UInt32 = 0
    var rc4_data_84: UInt32 = 0
    var rc4_data_85: UInt32 = 0
    var rc4_data_86: UInt32 = 0
    var rc4_data_87: UInt32 = 0
    var rc4_data_88: UInt32 = 0
    var rc4_data_89: UInt32 = 0
    var rc4_data_90: UInt32 = 0
    var rc4_data_91: UInt32 = 0
    var rc4_data_92: UInt32 = 0
    var rc4_data_93: UInt32 = 0
    var rc4_data_94: UInt32 = 0
    var rc4_data_95: UInt32 = 0
    var rc4_data_96: UInt32 = 0
    var rc4_data_97: UInt32 = 0
    var rc4_data_98: UInt32 = 0
    var rc4_data_99: UInt32 = 0
    var rc4_data_100: UInt32 = 0
    var rc4_data_101: UInt32 = 0
    var rc4_data_102: UInt32 = 0
    var rc4_data_103: UInt32 = 0
    var rc4_data_104: UInt32 = 0
    var rc4_data_105: UInt32 = 0
    var rc4_data_106: UInt32 = 0
    var rc4_data_107: UInt32 = 0
    var rc4_data_108: UInt32 = 0
    var rc4_data_109: UInt32 = 0
    var rc4_data_110: UInt32 = 0
    var rc4_data_111: UInt32 = 0
    var rc4_data_112: UInt32 = 0
    var rc4_data_113: UInt32 = 0
    var rc4_data_114: UInt32 = 0
    var rc4_data_115: UInt32 = 0
    var rc4_data_116: UInt32 = 0
    var rc4_data_117: UInt32 = 0
    var rc4_data_118: UInt32 = 0
    var rc4_data_119: UInt32 = 0
    var rc4_data_120: UInt32 = 0
    var rc4_data_121: UInt32 = 0
    var rc4_data_122: UInt32 = 0
    var rc4_data_123: UInt32 = 0
    var rc4_data_124: UInt32 = 0
    var rc4_data_125: UInt32 = 0
    var rc4_data_126: UInt32 = 0
    var rc4_data_127: UInt32 = 0
    var rc4_data_128: UInt32 = 0
    var rc4_data_129: UInt32 = 0
    var rc4_data_130: UInt32 = 0
    var rc4_data_131: UInt32 = 0
    var rc4_data_132: UInt32 = 0
    var rc4_data_133: UInt32 = 0
    var rc4_data_134: UInt32 = 0
    var rc4_data_135: UInt32 = 0
    var rc4_data_136: UInt32 = 0
    var rc4_data_137: UInt32 = 0
    var rc4_data_138: UInt32 = 0
    var rc4_data_139: UInt32 = 0
    var rc4_data_140: UInt32 = 0
    var rc4_data_141: UInt32 = 0
    var rc4_data_142: UInt32 = 0
    var rc4_data_143: UInt32 = 0
    var rc4_data_144: UInt32 = 0
    var rc4_data_145: UInt32 = 0
    var rc4_data_146: UInt32 = 0
    var rc4_data_147: UInt32 = 0
    var rc4_data_148: UInt32 = 0
    var rc4_data_149: UInt32 = 0
    var rc4_data_150: UInt32 = 0
    var rc4_data_151: UInt32 = 0
    var rc4_data_152: UInt32 = 0
    var rc4_data_153: UInt32 = 0
    var rc4_data_154: UInt32 = 0
    var rc4_data_155: UInt32 = 0
    var rc4_data_156: UInt32 = 0
    var rc4_data_157: UInt32 = 0
    var rc4_data_158: UInt32 = 0
    var rc4_data_159: UInt32 = 0
    var rc4_data_160: UInt32 = 0
    var rc4_data_161: UInt32 = 0
    var rc4_data_162: UInt32 = 0
    var rc4_data_163: UInt32 = 0
    var rc4_data_164: UInt32 = 0
    var rc4_data_165: UInt32 = 0
    var rc4_data_166: UInt32 = 0
    var rc4_data_167: UInt32 = 0
    var rc4_data_168: UInt32 = 0
    var rc4_data_169: UInt32 = 0
    var rc4_data_170: UInt32 = 0
    var rc4_data_171: UInt32 = 0
    var rc4_data_172: UInt32 = 0
    var rc4_data_173: UInt32 = 0
    var rc4_data_174: UInt32 = 0
    var rc4_data_175: UInt32 = 0
    var rc4_data_176: UInt32 = 0
    var rc4_data_177: UInt32 = 0
    var rc4_data_178: UInt32 = 0
    var rc4_data_179: UInt32 = 0
    var rc4_data_180: UInt32 = 0
    var rc4_data_181: UInt32 = 0
    var rc4_data_182: UInt32 = 0
    var rc4_data_183: UInt32 = 0
    var rc4_data_184: UInt32 = 0
    var rc4_data_185: UInt32 = 0
    var rc4_data_186: UInt32 = 0
    var rc4_data_187: UInt32 = 0
    var rc4_data_188: UInt32 = 0
    var rc4_data_189: UInt32 = 0
    var rc4_data_190: UInt32 = 0
    var rc4_data_191: UInt32 = 0
    var rc4_data_192: UInt32 = 0
    var rc4_data_193: UInt32 = 0
    var rc4_data_194: UInt32 = 0
    var rc4_data_195: UInt32 = 0
    var rc4_data_196: UInt32 = 0
    var rc4_data_197: UInt32 = 0
    var rc4_data_198: UInt32 = 0
    var rc4_data_199: UInt32 = 0
    var rc4_data_200: UInt32 = 0
    var rc4_data_201: UInt32 = 0
    var rc4_data_202: UInt32 = 0
    var rc4_data_203: UInt32 = 0
    var rc4_data_204: UInt32 = 0
    var rc4_data_205: UInt32 = 0
    var rc4_data_206: UInt32 = 0
    var rc4_data_207: UInt32 = 0
    var rc4_data_208: UInt32 = 0
    var rc4_data_209: UInt32 = 0
    var rc4_data_210: UInt32 = 0
    var rc4_data_211: UInt32 = 0
    var rc4_data_212: UInt32 = 0
    var rc4_data_213: UInt32 = 0
    var rc4_data_214: UInt32 = 0
    var rc4_data_215: UInt32 = 0
    var rc4_data_216: UInt32 = 0
    var rc4_data_217: UInt32 = 0
    var rc4_data_218: UInt32 = 0
    var rc4_data_219: UInt32 = 0
    var rc4_data_220: UInt32 = 0
    var rc4_data_221: UInt32 = 0
    var rc4_data_222: UInt32 = 0
    var rc4_data_223: UInt32 = 0
    var rc4_data_224: UInt32 = 0
    var rc4_data_225: UInt32 = 0
    var rc4_data_226: UInt32 = 0
    var rc4_data_227: UInt32 = 0
    var rc4_data_228: UInt32 = 0
    var rc4_data_229: UInt32 = 0
    var rc4_data_230: UInt32 = 0
    var rc4_data_231: UInt32 = 0
    var rc4_data_232: UInt32 = 0
    var rc4_data_233: UInt32 = 0
    var rc4_data_234: UInt32 = 0
    var rc4_data_235: UInt32 = 0
    var rc4_data_236: UInt32 = 0
    var rc4_data_237: UInt32 = 0
    var rc4_data_238: UInt32 = 0
    var rc4_data_239: UInt32 = 0
    var rc4_data_240: UInt32 = 0
    var rc4_data_241: UInt32 = 0
    var rc4_data_242: UInt32 = 0
    var rc4_data_243: UInt32 = 0
    var rc4_data_244: UInt32 = 0
    var rc4_data_245: UInt32 = 0
    var rc4_data_246: UInt32 = 0
    var rc4_data_247: UInt32 = 0
    var rc4_data_248: UInt32 = 0
    var rc4_data_249: UInt32 = 0
    var rc4_data_250: UInt32 = 0
    var rc4_data_251: UInt32 = 0
    var rc4_data_252: UInt32 = 0
    var rc4_data_253: UInt32 = 0
    var rc4_data_254: UInt32 = 0
    var rc4_data_255: UInt32 = 0
 
    public prop var data: Array<UInt32> {
        get() {
            [
                rc4_data_0, rc4_data_1, rc4_data_2, rc4_data_3, rc4_data_4, rc4_data_5, rc4_data_6, rc4_data_7, rc4_data_8, rc4_data_9, rc4_data_10, 
                rc4_data_11, rc4_data_12, rc4_data_13, rc4_data_14, rc4_data_15, rc4_data_16, rc4_data_17, rc4_data_18, rc4_data_19, rc4_data_20,
                rc4_data_21, rc4_data_22, rc4_data_23, rc4_data_24, rc4_data_25, rc4_data_26, rc4_data_27, rc4_data_28, rc4_data_29, rc4_data_30,
                rc4_data_31, rc4_data_32, rc4_data_33, rc4_data_34, rc4_data_35,rc4_data_36, rc4_data_37, rc4_data_38, rc4_data_39, rc4_data_40, 
                rc4_data_41, rc4_data_42, rc4_data_43, rc4_data_44,rc4_data_45, rc4_data_46, rc4_data_47, rc4_data_48, rc4_data_49, rc4_data_50,
                rc4_data_51, rc4_data_52, rc4_data_53, rc4_data_54, rc4_data_55, rc4_data_56, rc4_data_57, rc4_data_58, rc4_data_59, rc4_data_60,
                rc4_data_61, rc4_data_62, rc4_data_63, rc4_data_64, rc4_data_65, rc4_data_66, rc4_data_67, rc4_data_68, rc4_data_69, rc4_data_70,
                rc4_data_71, rc4_data_72, rc4_data_73, rc4_data_74, rc4_data_75, rc4_data_76, rc4_data_77, rc4_data_78, rc4_data_79, rc4_data_80,
                rc4_data_81, rc4_data_82, rc4_data_83, rc4_data_84, rc4_data_85, rc4_data_86, rc4_data_87, rc4_data_88, rc4_data_89, rc4_data_90,
                rc4_data_91, rc4_data_92, rc4_data_93, rc4_data_94, rc4_data_95, rc4_data_96, rc4_data_97, rc4_data_98, rc4_data_99, rc4_data_100,
                rc4_data_101, rc4_data_102,rc4_data_103, rc4_data_104, rc4_data_105, rc4_data_106, rc4_data_107, rc4_data_108, rc4_data_109, rc4_data_110,
                rc4_data_111, rc4_data_112, rc4_data_113, rc4_data_114, rc4_data_115, rc4_data_116, rc4_data_117, rc4_data_118, rc4_data_119, rc4_data_120,
                rc4_data_121, rc4_data_122, rc4_data_123, rc4_data_124, rc4_data_125, rc4_data_126, rc4_data_127, rc4_data_128, rc4_data_129, rc4_data_130,
                rc4_data_131, rc4_data_132, rc4_data_133, rc4_data_134, rc4_data_135,rc4_data_136, rc4_data_137, rc4_data_138, rc4_data_139, rc4_data_140, 
                rc4_data_141, rc4_data_142, rc4_data_143, rc4_data_144,rc4_data_145, rc4_data_146, rc4_data_147, rc4_data_148, rc4_data_149, rc4_data_150,
                rc4_data_151, rc4_data_152, rc4_data_153, rc4_data_154, rc4_data_155, rc4_data_156, rc4_data_157, rc4_data_158, rc4_data_159, rc4_data_160,
                rc4_data_161, rc4_data_162, rc4_data_163, rc4_data_164, rc4_data_165, rc4_data_166, rc4_data_167, rc4_data_168, rc4_data_169, rc4_data_170,
                rc4_data_171, rc4_data_172, rc4_data_173, rc4_data_174, rc4_data_175, rc4_data_176, rc4_data_177, rc4_data_178, rc4_data_179, rc4_data_180,
                rc4_data_181, rc4_data_182, rc4_data_183, rc4_data_184, rc4_data_185, rc4_data_186, rc4_data_187, rc4_data_188, rc4_data_189, rc4_data_190,
                rc4_data_191, rc4_data_192, rc4_data_193, rc4_data_194, rc4_data_195, rc4_data_196, rc4_data_197, rc4_data_198, rc4_data_199, rc4_data_200,
                rc4_data_201, rc4_data_202,rc4_data_203, rc4_data_204, rc4_data_205, rc4_data_206, rc4_data_207, rc4_data_208, rc4_data_209, rc4_data_210,
                rc4_data_211, rc4_data_212, rc4_data_213, rc4_data_214, rc4_data_215, rc4_data_216, rc4_data_217, rc4_data_218, rc4_data_219, rc4_data_220,
                rc4_data_221, rc4_data_222, rc4_data_223, rc4_data_224, rc4_data_225, rc4_data_226, rc4_data_227, rc4_data_228, rc4_data_229, rc4_data_230,
                rc4_data_231, rc4_data_232, rc4_data_233, rc4_data_234, rc4_data_235,rc4_data_236, rc4_data_237, rc4_data_238, rc4_data_239, rc4_data_240, 
                rc4_data_241, rc4_data_242, rc4_data_243, rc4_data_244,rc4_data_245, rc4_data_246, rc4_data_247, rc4_data_248, rc4_data_249, rc4_data_250,
                rc4_data_251, rc4_data_252, rc4_data_253, rc4_data_254, rc4_data_255
            ]
        }
        set(value) {
            if (value.size < 64) {
                println("value.size = ${value.size}")
                return
            }
            rc4_data_0 = value[0]
            rc4_data_1 = value[1]
            rc4_data_2 = value[2]
            rc4_data_3 = value[3]
            rc4_data_4 = value[4]
            rc4_data_5 = value[5]
            rc4_data_6 = value[6]
            rc4_data_7 = value[7]
            rc4_data_8 = value[8]
            rc4_data_9 = value[9] 
            rc4_data_10 = value[10] 
            rc4_data_11 = value[11] 
            rc4_data_12 = value[12] 
            rc4_data_13 = value[13] 
            rc4_data_14 = value[14] 
            rc4_data_15 = value[15] 
            rc4_data_16 = value[16]
            rc4_data_17 = value[17]
            rc4_data_18 = value[18]
            rc4_data_19 = value[19]
            rc4_data_20 = value[20]
            rc4_data_21 = value[21]
            rc4_data_22 = value[22]
            rc4_data_23 = value[23]
            rc4_data_24 = value[24]
            rc4_data_25 = value[25]
            rc4_data_26 = value[26]
            rc4_data_27 = value[27]
            rc4_data_28 = value[28]
            rc4_data_29 = value[29]
            rc4_data_30 = value[30]
            rc4_data_31 = value[31]
            rc4_data_32 = value[32]
            rc4_data_33 = value[33]
            rc4_data_34 = value[34]
            rc4_data_35 = value[35]
            rc4_data_36 = value[36]
            rc4_data_37 = value[37]
            rc4_data_38 = value[38]
            rc4_data_39 = value[39]
            rc4_data_40 = value[40]
            rc4_data_41 = value[41]
            rc4_data_42 = value[42]
            rc4_data_43 = value[43]
            rc4_data_44 = value[44]
            rc4_data_45 = value[45]
            rc4_data_46 = value[46]
            rc4_data_47 = value[47]
            rc4_data_48 = value[48]
            rc4_data_49 = value[49]
            rc4_data_50 = value[50]
            rc4_data_51 = value[51]
            rc4_data_52 = value[52]
            rc4_data_53 = value[53]
            rc4_data_54 = value[54]
            rc4_data_55 = value[55]
            rc4_data_56 = value[56]
            rc4_data_57 = value[57]
            rc4_data_58 = value[58]
            rc4_data_59 = value[59]
            rc4_data_60 = value[60]
            rc4_data_61 = value[61]
            rc4_data_62 = value[62]
            rc4_data_63 = value[63]
            rc4_data_64 = value[64]
            rc4_data_65 = value[65]
            rc4_data_66 = value[66]
            rc4_data_67 = value[67]
            rc4_data_68 = value[68]
            rc4_data_69 = value[69]
            rc4_data_70 = value[70]
            rc4_data_71 = value[71]
            rc4_data_72 = value[72]
            rc4_data_73 = value[73]
            rc4_data_74 = value[74]
            rc4_data_75 = value[75]
            rc4_data_76 = value[76]
            rc4_data_77 = value[77]
            rc4_data_78 = value[78]
            rc4_data_79 = value[79]
            rc4_data_80 = value[80]
            rc4_data_81 = value[81]
            rc4_data_82 = value[82]
            rc4_data_83 = value[83]
            rc4_data_84 = value[84]
            rc4_data_85 = value[84]
            rc4_data_86 = value[86]
            rc4_data_87 = value[87]
            rc4_data_88 = value[88]
            rc4_data_89 = value[89]
            rc4_data_90 = value[90]
            rc4_data_91 = value[91]
            rc4_data_92 = value[92]
            rc4_data_93 = value[93]
            rc4_data_94 = value[94]
            rc4_data_95 = value[95]
            rc4_data_96 = value[96]
            rc4_data_97 = value[97]
            rc4_data_98 = value[98]
            rc4_data_99 = value[99]
            rc4_data_100 = value[100]
            rc4_data_101 = value[101]
            rc4_data_102 = value[102]
            rc4_data_103 = value[103]
            rc4_data_104 = value[104]
            rc4_data_105 = value[105]
            rc4_data_106 = value[106]
            rc4_data_107 = value[107]
            rc4_data_108 = value[108]
            rc4_data_109 = value[109]
            rc4_data_110 = value[110]
            rc4_data_111 = value[111]
            rc4_data_112 = value[112]
            rc4_data_113 = value[113]
            rc4_data_114 = value[114]
            rc4_data_115 = value[115]
            rc4_data_116 = value[116]
            rc4_data_117 = value[117]
            rc4_data_118 = value[118]
            rc4_data_119 = value[119]
            rc4_data_120 = value[120]
            rc4_data_121 = value[121]
            rc4_data_122 = value[122]
            rc4_data_123 = value[123]
            rc4_data_124 = value[124]
            rc4_data_125 = value[125]
            rc4_data_126 = value[126]
            rc4_data_127 = value[127]
            rc4_data_128 = value[128]
            rc4_data_129 = value[129]
            rc4_data_130 = value[130]
            rc4_data_131 = value[131]
            rc4_data_132 = value[132]
            rc4_data_133 = value[133]
            rc4_data_134 = value[134]
            rc4_data_135 = value[135]
            rc4_data_136 = value[136]
            rc4_data_137 = value[137]
            rc4_data_138 = value[138]
            rc4_data_139 = value[139]
            rc4_data_140 = value[140]
            rc4_data_141 = value[141]
            rc4_data_142 = value[142]
            rc4_data_143 = value[143]
            rc4_data_144 = value[144]
            rc4_data_145 = value[145]
            rc4_data_146 = value[146]
            rc4_data_147 = value[147]
            rc4_data_148 = value[148]
            rc4_data_149 = value[149]
            rc4_data_150 = value[150]
            rc4_data_151 = value[151]
            rc4_data_152 = value[152]
            rc4_data_153 = value[153]
            rc4_data_154 = value[154]
            rc4_data_155 = value[155]
            rc4_data_156 = value[156]
            rc4_data_157 = value[157]
            rc4_data_158 = value[158]
            rc4_data_159 = value[159]
            rc4_data_160 = value[160]
            rc4_data_161 = value[161]
            rc4_data_162 = value[162]
            rc4_data_163 = value[163]
            rc4_data_164 = value[164]
            rc4_data_165 = value[165]
            rc4_data_166 = value[166]
            rc4_data_167 = value[167]
            rc4_data_168 = value[168]
            rc4_data_169 = value[169]
            rc4_data_170 = value[170]
            rc4_data_171 = value[171]
            rc4_data_172 = value[172]
            rc4_data_173 = value[173]
            rc4_data_174 = value[174]
            rc4_data_175 = value[175]
            rc4_data_176 = value[176]
            rc4_data_177 = value[177]
            rc4_data_178 = value[178]
            rc4_data_179 = value[179]
            rc4_data_180 = value[180]
            rc4_data_181 = value[181]
            rc4_data_182 = value[182]
            rc4_data_183 = value[183]
            rc4_data_184 = value[184]
            rc4_data_185 = value[185]
            rc4_data_186 = value[186]
            rc4_data_187 = value[187]
            rc4_data_188 = value[188]
            rc4_data_189 = value[189]
            rc4_data_190 = value[190]
            rc4_data_191 = value[191]
            rc4_data_192 = value[192]
            rc4_data_193 = value[193]
            rc4_data_194 = value[194]
            rc4_data_195 = value[195]
            rc4_data_196 = value[196]
            rc4_data_197 = value[197]
            rc4_data_198 = value[198]
            rc4_data_199 = value[199]
            rc4_data_200 = value[200]
            rc4_data_201 = value[201]
            rc4_data_202 = value[202]
            rc4_data_203 = value[203]
            rc4_data_204 = value[204]
            rc4_data_205 = value[205]
            rc4_data_206 = value[206]
            rc4_data_207 = value[207]
            rc4_data_208 = value[208]
            rc4_data_209 = value[209]
            rc4_data_210 = value[210]
            rc4_data_211 = value[211]
            rc4_data_212 = value[212]
            rc4_data_213 = value[213]
            rc4_data_214 = value[214]
            rc4_data_215 = value[215]
            rc4_data_216 = value[216]
            rc4_data_217 = value[217]
            rc4_data_218 = value[218]
            rc4_data_219 = value[219]
            rc4_data_220 = value[220]
            rc4_data_221 = value[221]
            rc4_data_222 = value[222]
            rc4_data_223 = value[223]
            rc4_data_224 = value[224]
            rc4_data_225 = value[225]
            rc4_data_226 = value[226]
            rc4_data_227 = value[227]
            rc4_data_228 = value[228]
            rc4_data_229 = value[229]
            rc4_data_230 = value[230]
            rc4_data_231 = value[231]
            rc4_data_232 = value[232]
            rc4_data_233 = value[233]
            rc4_data_234 = value[234]
            rc4_data_235 = value[235]
            rc4_data_236 = value[236]
            rc4_data_237 = value[237]
            rc4_data_238 = value[238]
            rc4_data_239 = value[239]
            rc4_data_240 = value[240]
            rc4_data_241 = value[241]
            rc4_data_242 = value[242]
            rc4_data_243 = value[243]
            rc4_data_244 = value[244]
            rc4_data_245 = value[245]
            rc4_data_246 = value[246]
            rc4_data_247 = value[247]
            rc4_data_248 = value[248]
            rc4_data_249 = value[249]
            rc4_data_250 = value[250]
            rc4_data_251 = value[251]
            rc4_data_252 = value[252]
            rc4_data_253 = value[253]
            rc4_data_254 = value[254]
            rc4_data_255 = value[255]
        }
    }
}

foreign func RC4_set_key(key: CPointer<RC4_KEY>, len: Int32, data: CPointer<UInt8>): CPointer<Unit>

foreign func RC4( key: CPointer<RC4_KEY>, len: Int32, indata: CPointer<UInt8>, outdata: CPointer<UInt8>): CPointer<Unit>

foreign func malloc(size: UIntNative): CPointer<Unit>

public func cjRc4SetKey(key: RC4KEY, len: Int32, data: Array<UInt8>): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    var ret = unsafe { RC4_set_key(key.rcptr, len, p1.pointer) }

}

public func cjRc4(key: RC4KEY, len: Int32, indata: Array<UInt8>, outdata: Array<UInt8>): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(indata) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outdata) }

    var ret = unsafe { RC4( key.rcptr, len, p1.pointer, p2.pointer) }
}

