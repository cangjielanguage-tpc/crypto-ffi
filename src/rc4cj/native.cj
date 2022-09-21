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
    var data_64: UInt32 = 0
    var data_65: UInt32 = 0
    var data_66: UInt32 = 0
    var data_67: UInt32 = 0
    var data_68: UInt32 = 0
    var data_69: UInt32 = 0
    var data_70: UInt32 = 0
    var data_71: UInt32 = 0
    var data_72: UInt32 = 0
    var data_73: UInt32 = 0
    var data_74: UInt32 = 0
    var data_75: UInt32 = 0
    var data_76: UInt32 = 0
    var data_77: UInt32 = 0
    var data_78: UInt32 = 0
    var data_79: UInt32 = 0
    var data_80: UInt32 = 0
    var data_81: UInt32 = 0
    var data_82: UInt32 = 0
    var data_83: UInt32 = 0
    var data_84: UInt32 = 0
    var data_85: UInt32 = 0
    var data_86: UInt32 = 0
    var data_87: UInt32 = 0
    var data_88: UInt32 = 0
    var data_89: UInt32 = 0
    var data_90: UInt32 = 0
    var data_91: UInt32 = 0
    var data_92: UInt32 = 0
    var data_93: UInt32 = 0
    var data_94: UInt32 = 0
    var data_95: UInt32 = 0
    var data_96: UInt32 = 0
    var data_97: UInt32 = 0
    var data_98: UInt32 = 0
    var data_99: UInt32 = 0
    var data_100: UInt32 = 0
    var data_101: UInt32 = 0
    var data_102: UInt32 = 0
    var data_103: UInt32 = 0
    var data_104: UInt32 = 0
    var data_105: UInt32 = 0
    var data_106: UInt32 = 0
    var data_107: UInt32 = 0
    var data_108: UInt32 = 0
    var data_109: UInt32 = 0
    var data_110: UInt32 = 0
    var data_111: UInt32 = 0
    var data_112: UInt32 = 0
    var data_113: UInt32 = 0
    var data_114: UInt32 = 0
    var data_115: UInt32 = 0
    var data_116: UInt32 = 0
    var data_117: UInt32 = 0
    var data_118: UInt32 = 0
    var data_119: UInt32 = 0
    var data_120: UInt32 = 0
    var data_121: UInt32 = 0
    var data_122: UInt32 = 0
    var data_123: UInt32 = 0
    var data_124: UInt32 = 0
    var data_125: UInt32 = 0
    var data_126: UInt32 = 0
    var data_127: UInt32 = 0
    var data_128: UInt32 = 0
    var data_129: UInt32 = 0
    var data_130: UInt32 = 0
    var data_131: UInt32 = 0
    var data_132: UInt32 = 0
    var data_133: UInt32 = 0
    var data_134: UInt32 = 0
    var data_135: UInt32 = 0
    var data_136: UInt32 = 0
    var data_137: UInt32 = 0
    var data_138: UInt32 = 0
    var data_139: UInt32 = 0
    var data_140: UInt32 = 0
    var data_141: UInt32 = 0
    var data_142: UInt32 = 0
    var data_143: UInt32 = 0
    var data_144: UInt32 = 0
    var data_145: UInt32 = 0
    var data_146: UInt32 = 0
    var data_147: UInt32 = 0
    var data_148: UInt32 = 0
    var data_149: UInt32 = 0
    var data_150: UInt32 = 0
    var data_151: UInt32 = 0
    var data_152: UInt32 = 0
    var data_153: UInt32 = 0
    var data_154: UInt32 = 0
    var data_155: UInt32 = 0
    var data_156: UInt32 = 0
    var data_157: UInt32 = 0
    var data_158: UInt32 = 0
    var data_159: UInt32 = 0
    var data_160: UInt32 = 0
    var data_161: UInt32 = 0
    var data_162: UInt32 = 0
    var data_163: UInt32 = 0
    var data_164: UInt32 = 0
    var data_165: UInt32 = 0
    var data_166: UInt32 = 0
    var data_167: UInt32 = 0
    var data_168: UInt32 = 0
    var data_169: UInt32 = 0
    var data_170: UInt32 = 0
    var data_171: UInt32 = 0
    var data_172: UInt32 = 0
    var data_173: UInt32 = 0
    var data_174: UInt32 = 0
    var data_175: UInt32 = 0
    var data_176: UInt32 = 0
    var data_177: UInt32 = 0
    var data_178: UInt32 = 0
    var data_179: UInt32 = 0
    var data_180: UInt32 = 0
    var data_181: UInt32 = 0
    var data_182: UInt32 = 0
    var data_183: UInt32 = 0
    var data_184: UInt32 = 0
    var data_185: UInt32 = 0
    var data_186: UInt32 = 0
    var data_187: UInt32 = 0
    var data_188: UInt32 = 0
    var data_189: UInt32 = 0
    var data_190: UInt32 = 0
    var data_191: UInt32 = 0
    var data_192: UInt32 = 0
    var data_193: UInt32 = 0
    var data_194: UInt32 = 0
    var data_195: UInt32 = 0
    var data_196: UInt32 = 0
    var data_197: UInt32 = 0
    var data_198: UInt32 = 0
    var data_199: UInt32 = 0
    var data_200: UInt32 = 0
    var data_201: UInt32 = 0
    var data_202: UInt32 = 0
    var data_203: UInt32 = 0
    var data_204: UInt32 = 0
    var data_205: UInt32 = 0
    var data_206: UInt32 = 0
    var data_207: UInt32 = 0
    var data_208: UInt32 = 0
    var data_209: UInt32 = 0
    var data_210: UInt32 = 0
    var data_211: UInt32 = 0
    var data_212: UInt32 = 0
    var data_213: UInt32 = 0
    var data_214: UInt32 = 0
    var data_215: UInt32 = 0
    var data_216: UInt32 = 0
    var data_217: UInt32 = 0
    var data_218: UInt32 = 0
    var data_219: UInt32 = 0
    var data_220: UInt32 = 0
    var data_221: UInt32 = 0
    var data_222: UInt32 = 0
    var data_223: UInt32 = 0
    var data_224: UInt32 = 0
    var data_225: UInt32 = 0
    var data_226: UInt32 = 0
    var data_227: UInt32 = 0
    var data_228: UInt32 = 0
    var data_229: UInt32 = 0
    var data_230: UInt32 = 0
    var data_231: UInt32 = 0
    var data_232: UInt32 = 0
    var data_233: UInt32 = 0
    var data_234: UInt32 = 0
    var data_235: UInt32 = 0
    var data_236: UInt32 = 0
    var data_237: UInt32 = 0
    var data_238: UInt32 = 0
    var data_239: UInt32 = 0
    var data_240: UInt32 = 0
    var data_241: UInt32 = 0
    var data_242: UInt32 = 0
    var data_243: UInt32 = 0
    var data_244: UInt32 = 0
    var data_245: UInt32 = 0
    var data_246: UInt32 = 0
    var data_247: UInt32 = 0
    var data_248: UInt32 = 0
    var data_249: UInt32 = 0
    var data_250: UInt32 = 0
    var data_251: UInt32 = 0
    var data_252: UInt32 = 0
    var data_253: UInt32 = 0
    var data_254: UInt32 = 0
    var data_255: UInt32 = 0
 
    public prop var data: Array<UInt32> {
        get() {
            [
                data_0, data_1, data_2, data_3, data_4, data_5, data_6, data_7, data_8, data_9, data_10, 
                data_11, data_12, data_13, data_14, data_15, data_16, data_17, data_18, data_19, data_20,
                data_21, data_22, data_23, data_24, data_25, data_26, data_27, data_28, data_29, data_30,
                data_31, data_32, data_33, data_34, data_35,data_36, data_37, data_38, data_39, data_40, 
                data_41, data_42, data_43, data_44,data_45, data_46, data_47, data_48, data_49, data_50,
                data_51, data_52, data_53, data_54, data_55, data_56, data_57, data_58, data_59, data_60,
                data_61, data_62, data_63, data_64, data_65, data_66, data_67, data_68, data_69, data_70,
                data_71, data_72, data_73, data_74, data_75, data_76, data_77, data_78, data_79, data_80,
                data_81, data_82, data_83, data_84, data_85, data_86, data_87, data_88, data_89, data_90,
                data_91, data_92, data_93, data_94, data_95, data_96, data_97, data_98, data_99, data_100,
                data_101, data_102,data_103, data_104, data_105, data_106, data_107, data_108, data_109, data_110,
                data_111, data_112, data_113, data_114, data_115, data_116, data_117, data_118, data_119, data_120,
                data_121, data_122, data_123, data_124, data_125, data_126, data_127, data_128, data_129, data_130,
                data_131, data_132, data_133, data_134, data_135,data_136, data_137, data_138, data_139, data_140, 
                data_141, data_142, data_143, data_144,data_145, data_146, data_147, data_148, data_149, data_150,
                data_151, data_152, data_153, data_154, data_155, data_156, data_157, data_158, data_159, data_160,
                data_161, data_162, data_163, data_164, data_165, data_166, data_167, data_168, data_169, data_170,
                data_171, data_172, data_173, data_174, data_175, data_176, data_177, data_178, data_179, data_180,
                data_181, data_182, data_183, data_184, data_185, data_186, data_187, data_188, data_189, data_190,
                data_191, data_192, data_193, data_194, data_195, data_196, data_197, data_198, data_199, data_200,
                data_201, data_202,data_203, data_204, data_205, data_206, data_207, data_208, data_209, data_210,
                data_211, data_212, data_213, data_214, data_215, data_216, data_217, data_218, data_219, data_220,
                data_221, data_222, data_223, data_224, data_225, data_226, data_227, data_228, data_229, data_230,
                data_231, data_232, data_233, data_234, data_235,data_236, data_237, data_238, data_239, data_240, 
                data_241, data_242, data_243, data_244,data_245, data_246, data_247, data_248, data_249, data_250,
                data_251, data_252, data_253, data_254, data_255
            ]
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
            data_64 = value[64]
            data_65 = value[65]
            data_66 = value[66]
            data_67 = value[67]
            data_68 = value[68]
            data_69 = value[69]
            data_70 = value[70]
            data_71 = value[71]
            data_72 = value[72]
            data_73 = value[73]
            data_74 = value[74]
            data_75 = value[75]
            data_76 = value[76]
            data_77 = value[77]
            data_78 = value[78]
            data_79 = value[79]
            data_80 = value[80]
            data_81 = value[81]
            data_82 = value[82]
            data_83 = value[83]
            data_84 = value[84]
            data_85 = value[84]
            data_86 = value[86]
            data_87 = value[87]
            data_88 = value[88]
            data_89 = value[89]
            data_90 = value[90]
            data_91 = value[91]
            data_92 = value[92]
            data_93 = value[93]
            data_94 = value[94]
            data_95 = value[95]
            data_96 = value[96]
            data_97 = value[97]
            data_98 = value[98]
            data_99 = value[99]
            data_100 = value[100]
            data_101 = value[101]
            data_102 = value[102]
            data_103 = value[103]
            data_104 = value[104]
            data_105 = value[105]
            data_106 = value[106]
            data_107 = value[107]
            data_108 = value[108]
            data_109 = value[109]
            data_110 = value[110]
            data_111 = value[111]
            data_112 = value[112]
            data_113 = value[113]
            data_114 = value[114]
            data_115 = value[115]
            data_116 = value[116]
            data_117 = value[117]
            data_118 = value[118]
            data_119 = value[119]
            data_120 = value[120]
            data_121 = value[121]
            data_122 = value[122]
            data_123 = value[123]
            data_124 = value[124]
            data_125 = value[125]
            data_126 = value[126]
            data_127 = value[127]
            data_128 = value[128]
            data_129 = value[129]
            data_130 = value[130]
            data_131 = value[131]
            data_132 = value[132]
            data_133 = value[133]
            data_134 = value[134]
            data_135 = value[135]
            data_136 = value[136]
            data_137 = value[137]
            data_138 = value[138]
            data_139 = value[139]
            data_140 = value[140]
            data_141 = value[141]
            data_142 = value[142]
            data_143 = value[143]
            data_144 = value[144]
            data_145 = value[145]
            data_146 = value[146]
            data_147 = value[147]
            data_148 = value[148]
            data_149 = value[149]
            data_150 = value[150]
            data_151 = value[151]
            data_152 = value[152]
            data_153 = value[153]
            data_154 = value[154]
            data_155 = value[155]
            data_156 = value[156]
            data_157 = value[157]
            data_158 = value[158]
            data_159 = value[159]
            data_160 = value[160]
            data_161 = value[161]
            data_162 = value[162]
            data_163 = value[163]
            data_164 = value[164]
            data_165 = value[165]
            data_166 = value[166]
            data_167 = value[167]
            data_168 = value[168]
            data_169 = value[169]
            data_170 = value[170]
            data_171 = value[171]
            data_172 = value[172]
            data_173 = value[173]
            data_174 = value[174]
            data_175 = value[175]
            data_176 = value[176]
            data_177 = value[177]
            data_178 = value[178]
            data_179 = value[179]
            data_180 = value[180]
            data_181 = value[181]
            data_182 = value[182]
            data_183 = value[183]
            data_184 = value[184]
            data_185 = value[185]
            data_186 = value[186]
            data_187 = value[187]
            data_188 = value[188]
            data_189 = value[189]
            data_190 = value[190]
            data_191 = value[191]
            data_192 = value[192]
            data_193 = value[193]
            data_194 = value[194]
            data_195 = value[195]
            data_196 = value[196]
            data_197 = value[197]
            data_198 = value[198]
            data_199 = value[199]
            data_200 = value[200]
            data_201 = value[201]
            data_202 = value[202]
            data_203 = value[203]
            data_204 = value[204]
            data_205 = value[205]
            data_206 = value[206]
            data_207 = value[207]
            data_208 = value[208]
            data_209 = value[209]
            data_210 = value[210]
            data_211 = value[211]
            data_212 = value[212]
            data_213 = value[213]
            data_214 = value[214]
            data_215 = value[215]
            data_216 = value[216]
            data_217 = value[217]
            data_218 = value[218]
            data_219 = value[219]
            data_220 = value[220]
            data_221 = value[221]
            data_222 = value[222]
            data_223 = value[223]
            data_224 = value[224]
            data_225 = value[225]
            data_226 = value[226]
            data_227 = value[227]
            data_228 = value[228]
            data_229 = value[229]
            data_230 = value[230]
            data_231 = value[231]
            data_232 = value[232]
            data_233 = value[233]
            data_234 = value[234]
            data_235 = value[235]
            data_236 = value[236]
            data_237 = value[237]
            data_238 = value[238]
            data_239 = value[239]
            data_240 = value[240]
            data_241 = value[241]
            data_242 = value[242]
            data_243 = value[243]
            data_244 = value[244]
            data_245 = value[245]
            data_246 = value[246]
            data_247 = value[247]
            data_248 = value[248]
            data_249 = value[249]
            data_250 = value[250]
            data_251 = value[251]
            data_252 = value[252]
            data_253 = value[253]
            data_254 = value[254]
            data_255 = value[255]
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

