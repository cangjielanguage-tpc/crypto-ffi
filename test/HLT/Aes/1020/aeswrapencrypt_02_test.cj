//3rd_party_lib:crypto-ffi/build/crypto_ffi
//dependence:common.cj

import std.unittest.*
import std.unittest.testmacro.*
import crypto_ffi.aescj.*
import crypto_ffi.utils.*

import stdx.encoding.base64.*
import std.collection.*
import std.unicode.*

@Test
public class AesWrapEncryptTestB {
    // 验证: inside: Array<UInt8>
    @TestCase
    public func aes_test_030():Unit{ 
        aesSetEncryptKey(userKey, 128 ,keyA) // 处理加密方法的密钥, 输出到key中
        aesSetDecryptKey(userKey, 128, keyB) // 处理解密方法的密钥, 输出到key中
        var flag = false
        /***** 输入长度为16字符串 ******/
        var outAndInA: Array<UInt8> = Array<UInt8>(password_16.size + 8, repeat:0) // 加密时的输出/解密时的输入
        var outResultA: Array<UInt8> = Array<UInt8>(outAndInA.size - 8, repeat:0) // 解密时的输出
        aesWrapEncrypt(keyA, offset_8, outAndInA, password_16) // 加密
        aesUnWrapEncrypt(keyB, offset_8, outResultA, outAndInA) // 解密
        @Assert(outResultA, password_16) // 验证解密后的密码是否正确

        /***** 输入长度为16中文 ******/
        var outAndInB: Array<UInt8> = Array<UInt8>(password_zh_24.size + 8, repeat:0) 
        var outResultB: Array<UInt8> = Array<UInt8>(outAndInB.size - 8, repeat:0)
        aesWrapEncrypt(keyA, offset_8, outAndInB, password_zh_24)
        aesUnWrapEncrypt(keyB, offset_8, outResultB, outAndInB)
        @Assert(outResultB, password_zh_24)

        /***** 输入长度为16特殊字符 ******/
        var outAndInC: Array<UInt8> = Array<UInt8>(password_charA_16.size + 8, repeat:0) 
        var outResultC: Array<UInt8> = Array<UInt8>(outAndInC.size - 8, repeat:0)
        aesWrapEncrypt(keyA, offset_8, outAndInC, password_charA_16)
        aesUnWrapEncrypt(keyB, offset_8, outResultC, outAndInC)
        @Assert(outResultC, password_charA_16)

        var outAndInD: Array<UInt8> = Array<UInt8>(password_charB_16.size + 8, repeat:0) 
        var outResultD: Array<UInt8> = Array<UInt8>(outAndInD.size - 8, repeat:0)
        aesWrapEncrypt(keyA, offset_8, outAndInD, password_charB_16)
        aesUnWrapEncrypt(keyB, offset_8, outResultD, outAndInD)
        @Assert(outResultD, password_charB_16)

        var outAndInE: Array<UInt8> = Array<UInt8>(password_charC_16.size + 8, repeat:0) 
        var outResultE: Array<UInt8> = Array<UInt8>(outAndInE.size - 8, repeat:0)
        aesWrapEncrypt(keyA, offset_8, outAndInE, password_charC_16)
        aesUnWrapEncrypt(keyB, offset_8, outResultE, outAndInE)
        @Assert(outResultE, password_charC_16)

        /***** 输入长度为0 ******/
        try {
            var outAndInF: Array<UInt8> = Array<UInt8>(password_0.size + 8, repeat:0) 
            var outResultF: Array<UInt8> = Array<UInt8>(outAndInF.size - 8, repeat:0)
            aesWrapEncrypt(keyA, offset_8, outAndInF, password_0)
            aesUnWrapEncrypt(keyB, offset_8, outResultF, outAndInF)
            @Assert(outResultF, password_0)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Assert(flag)
    }

    // 验证: inside: Array<UInt8>
    @TestCase
    public func aes_test_031():Unit{
        aesSetEncryptKey(userKey, 128 ,keyA) // 处理加密方法的密钥, 输出到key中 
        aesSetDecryptKey(userKey, 128, keyB) // 处理解密方法的密钥, 输出到key中
        var flag = false
        /***** 输入长度为32字符串 ******/
        var outAndInA: Array<UInt8> = Array<UInt8>(password_32.size + 8, repeat:0) // 加密时的输出/解密时的输入
        var outResultA: Array<UInt8> = Array<UInt8>(outAndInA.size - 8, repeat:0) // 解密时的输出
        aesWrapEncrypt(keyA, offset_8, outAndInA, password_32) // 加密
        aesUnWrapEncrypt(keyB, offset_8, outResultA, outAndInA) // 解密 
        @Assert(outResultA, password_32) // 验证解密后的密码是否正确

        /***** 输入长度为48中文 ******/
        var outAndInB: Array<UInt8> = Array<UInt8>(password_zh_48.size + 8, repeat:0) 
        var outResultB: Array<UInt8> = Array<UInt8>(outAndInB.size - 8, repeat:0)
        aesWrapEncrypt(keyA, offset_8, outAndInB, password_zh_48)
        aesUnWrapEncrypt(keyB, offset_8, outResultB, outAndInB)
        @Assert(outResultB, password_zh_48)

        /***** 输入长度为32特殊字符 ******/
        var outAndInC: Array<UInt8> = Array<UInt8>(password_charA_32.size + 8, repeat:0) 
        var outResultC: Array<UInt8> = Array<UInt8>(outAndInC.size - 8, repeat:0)
        aesWrapEncrypt(keyA, offset_8, outAndInC, password_charA_32)
        aesUnWrapEncrypt(keyB, offset_8, outResultC, outAndInC)
        @Assert(outResultC, password_charA_32)

        var outAndInD: Array<UInt8> = Array<UInt8>(password_charB_32.size + 8, repeat:0) 
        var outResultD: Array<UInt8> = Array<UInt8>(outAndInD.size - 8, repeat:0)
        aesWrapEncrypt(keyA, offset_8, outAndInD, password_charB_32)
        aesUnWrapEncrypt(keyB, offset_8, outResultD, outAndInD)
        @Assert(outResultD, password_charB_32)

        /***** 输入长度为17字符串 ******/
        try {
            var outAndInE: Array<UInt8> = Array<UInt8>(password_17.size + 8, repeat:0) 
            var outResultE: Array<UInt8> = Array<UInt8>(outAndInE.size - 8, repeat:0)
            aesWrapEncrypt(keyA, offset_8, outAndInE, password_17)
            aesUnWrapEncrypt(keyB, offset_8, outResultE, outAndInE)
            @Assert(outResultE, password_17)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Assert(flag)
    }

    // 验证: inside: Array<UInt8>
    @TestCase
    public func aes_test_032():Unit{       
        aesSetEncryptKey(userKey, 128 ,keyA) // 处理加密方法的密钥, 输出到key中
        aesSetDecryptKey(userKey, 128, keyB) // 处理解密方法的密钥, 输出到key中

        /***** 输入密码明文，不加密直接进行解密 ******/  
        var outAndInA: Array<UInt8> = Array<UInt8>(password_16.size + 8, repeat:0) // 加密时的输出/解密时的输入 
        var outResultA: Array<UInt8> = Array<UInt8>(outAndInA.size - 8, repeat:0) // 解密时的输出
        aesUnWrapEncrypt(keyB, offset_8, outResultA, outAndInA) // 解密
        @Assert(outResultA != password_16) // 验证解密后的密码是否正确
    }
}