//3rd_party_lib:crypto-ffi/build/crypto_ffi
//dependence:common.cj

import std.unittest.*
import std.unittest.testmacro.*
import crypto_ffi.aescj.*
import crypto_ffi.utils.*

import stdx.encoding.base64.*
import std.collection.*
import std.unicode.*

// 方法: public func aesUnWrapEncrypt(key: AESKEY, ivec: Array<UInt8>, outsizhengcde: Array<UInt8>, inside: Array<UInt8>): Unit
// 方法: public func aesWrapEncrypt(key: AESKEY, ivec: Array<UInt8>, outside: Array<UInt8>, inside: Array<UInt8>): Unit
@Test
public class AesWrapEncryptTestA {
    // 验证: key: AESKEY 
    @TestCase
    public func aes_test_027():Unit{
        /***** 一次加密一次解密 *****/
        var outAndInA: Array<UInt8> = Array<UInt8>(password_16.size + 8, repeat:0) // 加密时的输出/解密时的输入  
        var outResultA: Array<UInt8> = Array<UInt8>(outAndInA.size - 8, repeat:0) // 解密时的输出
        aesSetEncryptKey(userKey, 128 ,key) // 处理加密方法的密钥, 输出到key中 
        aesWrapEncrypt(key, offset_8, outAndInA, password_16) // 加密 
        aesSetDecryptKey(userKey, 128, key) // 处理解密方法的密钥, 输出到key中
        aesUnWrapEncrypt(key, offset_8, outResultA, outAndInA) // 解密 
        @Assert(outResultA, password_16) // 验证解密后的密码是否正确

        /****** 同一个key反复加密 *****/
        var outAndInB_1: Array<UInt8> = Array<UInt8>(password_16.size + 8, repeat:0) 
        var outAndInB_2: Array<UInt8> = Array<UInt8>(outAndInB_1.size + 8, repeat:0) 
        var outAndInB_3: Array<UInt8> = Array<UInt8>(outAndInB_2.size + 8, repeat:0) 
        aesSetEncryptKey(userKey, 128 ,key) 
        aesWrapEncrypt(key, offset_8, outAndInB_1, password_16)
        aesWrapEncrypt(key, offset_8, outAndInB_2, outAndInB_1)
        aesWrapEncrypt(key, offset_8, outAndInB_3, outAndInB_2)
        aesSetDecryptKey(userKey, 128, key)
        var outResultB_1: Array<UInt8> = Array<UInt8>(outAndInB_3.size - 8, repeat:0)
        aesUnWrapEncrypt(key, offset_8, outResultB_1, outAndInB_3)
        var outResultB_2: Array<UInt8> = Array<UInt8>(outResultB_1.size - 8, repeat:0)
        aesUnWrapEncrypt(key, offset_8, outResultB_2, outResultB_1)
        var outResultB_3: Array<UInt8> = Array<UInt8>(outResultB_2.size - 8, repeat:0)
        aesUnWrapEncrypt(key, offset_8, outResultB_3, outResultB_2)
        @Assert(outResultB_3, password_16)
        
        /***** 不同key反复加密 *******/
        var outAndInC_1: Array<UInt8> = Array<UInt8>(password_16.size + 8, repeat:0) 
        var outAndInC_2: Array<UInt8> = Array<UInt8>(outAndInC_1.size + 8, repeat:0) 
        var outAndInC_3: Array<UInt8> = Array<UInt8>(outAndInC_2.size + 8, repeat:0) 
        aesSetEncryptKey(userKeyA, 128 ,keyA) 
        aesWrapEncrypt(keyA, offset_8, outAndInC_1, password_16)
        aesSetEncryptKey(userKeyB, 128 ,keyB) 
        aesWrapEncrypt(keyB, offset_8, outAndInC_2, outAndInC_1)
        aesSetEncryptKey(userKeyC, 128 ,keyC) 
        aesWrapEncrypt(keyC, offset_8, outAndInC_3, outAndInC_2)
        aesSetDecryptKey(userKeyC, 128, keyC)
        var outResultC_1: Array<UInt8> = Array<UInt8>(outAndInC_3.size - 8, repeat:0)
        aesUnWrapEncrypt(keyC, offset_8, outResultC_1, outAndInC_3)
        aesSetDecryptKey(userKeyB, 128, keyB)
        var outResultC_2: Array<UInt8> = Array<UInt8>(outResultC_1.size - 8, repeat:0)
        aesUnWrapEncrypt(keyB, offset_8, outResultC_2, outResultC_1)
        aesSetDecryptKey(userKeyA, 128, keyA)
        var outResultC_3: Array<UInt8> = Array<UInt8>(outResultC_2.size - 8, repeat:0)
        aesUnWrapEncrypt(keyA, offset_8, outResultC_3, outResultC_2)
        @Assert(outResultC_3, password_16)
        
        /***** 不同key加密用错误key解密 ******/
        var outAndInD: Array<UInt8> = Array<UInt8>(password_16.size + 8, repeat:0) 
        var outResultD: Array<UInt8> = Array<UInt8>(outAndInD.size - 8, repeat:0)
        aesSetEncryptKey(userKeyA, 128 ,keyA) 
        aesWrapEncrypt(keyA, offset_8, outAndInD, password_16)
        aesSetDecryptKey(userKeyB, 128, keyB)
        aesUnWrapEncrypt(keyB, offset_8, outResultD, outAndInD)
        @Assert(outResultD != password_16)
    }

    // 验证: ivec: Array<UInt8> 
    @TestCase
    public func aes_test_028():Unit{ 
        var outAndInA: Array<UInt8> = Array<UInt8>(password_16.size + 8, repeat:0) // 加密时的输出/解密时的输入 
        var outResultA: Array<UInt8> = Array<UInt8>(outAndInA.size - 8, repeat:0) // 解密时的输出

        aesSetEncryptKey(userKey, 128 ,keyA) // 处理加密方法的密钥, 输出到key中
        aesSetDecryptKey(userKey, 128, keyB) // 处理解密方法的密钥, 输出到key中

        var flag = false
        /***** 偏移量长度为8 正常字符 ******/
        aesWrapEncrypt(keyA, offset_8, outAndInA, password_16) // 加密
        aesUnWrapEncrypt(keyB, offset_8, outResultA, outAndInA) // 解密
        @Assert(outResultA, password_16) // 验证解密后的密码是否正确

        /***** 偏移量长度 中文字符 ******/
        try {
            aesWrapEncrypt(keyA, offset_zh_48, outAndInA, password_16)
            aesUnWrapEncrypt(keyB, offset_zh_48, outResultA, outAndInA)
            @Assert(outResultA, password_16)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Assert(flag)
        
        /***** 偏移量长度为8 特殊字符 *****/
        aesWrapEncrypt(keyA, offset_charA_8, outAndInA, password_16)
        aesUnWrapEncrypt(keyB, offset_charA_8, outResultA, outAndInA)
        @Assert(outResultA, password_16)

        aesWrapEncrypt(keyA, offset_charB_8, outAndInA, password_16)
        aesUnWrapEncrypt(keyB, offset_charB_8, outResultA, outAndInA)
        @Assert(outResultA, password_16)

        aesWrapEncrypt(keyA, offset_charC_8, outAndInA, password_16)
        aesUnWrapEncrypt(keyB, offset_charC_8, outResultA, outAndInA)
        @Assert(outResultA, password_16)

        aesWrapEncrypt(keyA, offset_charD_8, outAndInA, password_16)
        aesUnWrapEncrypt(keyB, offset_charD_8, outResultA, outAndInA)
        @Assert(outResultA, password_16)

        aesWrapEncrypt(keyA, offset_charE_8, outAndInA, password_16)
        aesUnWrapEncrypt(keyB, offset_charE_8, outResultA, outAndInA)
        @Assert(outResultA, password_16)
    }

    // 验证: ivec: Array<UInt8> 
    @TestCase
    public func aes_test_029():Unit{
        // 加密时的输出/解密时的输入
        var outAndInA: Array<UInt8> = Array<UInt8>(password_16.size + 8, repeat:0) 
        // 解密时的输出
        var outResultA: Array<UInt8> = Array<UInt8>(outAndInA.size - 8, repeat:0)
        var flag = false
        // 处理加密方法的密钥, 输出到key中
        aesSetEncryptKey(userKey, 128 ,keyA)
        // 处理解密方法的密钥, 输出到key中
        aesSetDecryptKey(userKey, 128, keyB)

        /***** 偏移量长度为0 ******/
        aesWrapEncrypt(keyA, offset_0, outAndInA, password_16) // 加密 
        aesUnWrapEncrypt(keyB, offset_0, outResultA, outAndInA) // 解密   
        @Assert(outResultA, password_16) // 验证解密后的密码是否正确

        /***** 偏移量长度为16 ******/
        flag = false
        try {
            aesWrapEncrypt(keyA, offset_16, outAndInA, password_16)
            aesUnWrapEncrypt(keyB, offset_16, outResultA, outAndInA)
            @Assert(outResultA, password_16)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Assert(flag)

        /***** 偏移量长度为15 ******/
        flag = false
        try {
            aesWrapEncrypt(keyA, offset_15, outAndInA, password_16)
            aesUnWrapEncrypt(keyB, offset_15, outResultA, outAndInA)
            @Assert(outResultA, password_16)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Assert(flag)

        /***** 加密解密偏移量不同 ******/
        aesWrapEncrypt(keyA, offsetA_8, outAndInA, password_16)
        aesUnWrapEncrypt(keyB, offsetB_8, outResultA, outAndInA)
        @Assert(outResultA != password_16)
    }
}