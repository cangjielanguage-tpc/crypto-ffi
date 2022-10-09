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
}

foreign func RC4_set_key(key: CPointer<RC4_KEY>, len: Int32, data: CPointer<UInt8>): CPointer<Unit>

foreign func RC4( key: CPointer<RC4_KEY>, len: Int32, indata: CPointer<UInt8>, outdata: CPointer<UInt8>): CPointer<Unit>

foreign func malloc(size: UIntNative): CPointer<Unit>

public func cjRc4SetKey(key: RC4KEY, len: Int32, data: Array<UInt8>): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(data) }
    var ret = unsafe { RC4_set_key(key.rcptr, len, p1.pointer) }
    unsafe { releaseArrayRawData(p1) }
}

public func cjRc4(key: RC4KEY, len: Int32, indata: Array<UInt8>, outdata: Array<UInt8>): Unit {
    let p1: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(indata) }
    let p2: CPointerHandle<UInt8> = unsafe { acquireArrayRawData(outdata) }

    var ret = unsafe { RC4( key.rcptr, len, p1.pointer, p2.pointer) }
    unsafe { releaseArrayRawData(p1) }
    unsafe { releaseArrayRawData(p2) }
}

