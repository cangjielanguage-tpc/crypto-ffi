//3rd_party_lib:crypto4cj/build/crypto4cj
//dependence:common.cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import aescj.*
from crypto4cj import utils.*

from encoding import base64.*
from std import collection.*
from std import unicode.*

@Test
public class AesWrapEncryptTestC {
    // 验证: outside: Array<UInt8>
    @TestCase
    public func aes_test_033():Unit{
        aesSetEncryptKey(userKey, 128 ,keyA) // 处理加密方法的密钥, 输出到key中
        aesSetDecryptKey(userKey, 128, keyB) // 处理解密方法的密钥, 输出到key中

        var flag = false
        /***** 加密时的输出24 输入16 ******/
        var outAndInA: Array<UInt8> = Array<UInt8>(password_16.size + 8, item:0) // 加密时的输出/解密时的输入
        aesWrapEncrypt(keyA, offset_8, outAndInA, password_16) // 加密
        var outResultA: Array<UInt8> = Array<UInt8>(outAndInA.size - 8, item:0) // 解密时的输出
        aesUnWrapEncrypt(keyB, offset_8, outResultA, outAndInA) // 解密
        @Expect(outResultA, password_16) // 验证解密后的密码是否正确

        /***** 加密时的输出16 输入16 ******/
        try {
            var outAndInB: Array<UInt8> = Array<UInt8>(password_16.size, item:0) 
            aesWrapEncrypt(keyA, offset_8, outAndInB, password_16)
            var outResultB: Array<UInt8> = Array<UInt8>(password_16.size - 8, item:0)
            aesUnWrapEncrypt(keyB, offset_8, outResultB, outAndInB)
            @Expect(outResultB, password_16)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)

        /***** 加密时的输出32 输入16 ******/
        var outAndInC: Array<UInt8> = Array<UInt8>(password_16.size + 16, item:0) 
        aesWrapEncrypt(keyA, offset_8, outAndInC, password_16)
        var outResultC: Array<UInt8> = Array<UInt8>(outAndInC.size - 8, item:0)
        aesUnWrapEncrypt(keyB, offset_8, outResultC, outAndInC)
        // left: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
        // right: [49, 50, 51, 52, 53, 54, 55, 56, 97, 98, 99, 100, 101, 102, 103, 104]
        @Expect(outResultC != password_16)

        /***** 加密时的输出0 输入16 ******/
        flag = false
        try {
            var outAndInD: Array<UInt8> = Array<UInt8>(0, item:0) 
            aesWrapEncrypt(keyA, offset_8, outAndInD, password_16)
            var outResultD: Array<UInt8> = Array<UInt8>(outAndInD.size - 8, item:0)
            aesUnWrapEncrypt(keyB, offset_8, outResultD, outAndInD)
            @Expect(outResultD, password_16)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)

        /***** 加密时的输出24 输入16 输出数组不为空 ******/
        var outAndInE: Array<UInt8> = "中文字符中文字符".toUtf8Array() 
        aesWrapEncrypt(keyA, offset_8, outAndInE, password_16)
        var outResultE: Array<UInt8> = Array<UInt8>(outAndInE.size - 8, item:0)
        aesUnWrapEncrypt(keyB, offset_8, outResultE, outAndInE)
        @Expect(outResultE, password_16)
    }

    // 验证: outside: Array<UInt8>
    @TestCase
    public func aes_test_034():Unit{
        aesSetEncryptKey(userKey, 128 ,keyA) // 处理加密方法的密钥, 输出到key中
        aesSetDecryptKey(userKey, 128, keyB) // 处理解密方法的密钥, 输出到key中

        var flag = false
        /***** 解密时的输出16 输入24 ******/
        var outAndInA: Array<UInt8> = Array<UInt8>(password_16.size + 8, item:0) // 加密时的输出/解密时的输入
        aesWrapEncrypt(keyA, offset_8, outAndInA, password_16) // 加密
        var outResultA: Array<UInt8> = Array<UInt8>(16, item:0) // 解密时的输出
        aesUnWrapEncrypt(keyB, offset_8, outResultA, outAndInA) // 解密
        @Expect(outResultA, password_16) // 验证解密后的密码是否正确

        /***** 解密时的输出24 输入24 ******/
        var outAndInB: Array<UInt8> = Array<UInt8>(password_16.size + 8, item:0) 
        aesWrapEncrypt(keyA, offset_8, outAndInB, password_16)
        var outResultB: Array<UInt8> = Array<UInt8>(password_16.size + 8, item:0)
        aesUnWrapEncrypt(keyB, offset_8, outResultB, outAndInB)
        // left: [49, 50, 51, 52, 53, 54, 55, 56, 97, 98, 99, 100, 101, 102, 103, 104, 0, 0, 0, 0, 0, 0, 0, 0]
        // right: [49, 50, 51, 52, 53, 54, 55, 56, 97, 98, 99, 100, 101, 102, 103, 104]
        @Expect(outResultB != password_16)

        /***** 解密时的输出0 输入16 ******/
        flag = false
        try {
            var outAndInD: Array<UInt8> = Array<UInt8>(password_16.size + 8, item:0) 
            aesWrapEncrypt(keyA, offset_8, outAndInD, password_16)
            var outResultD: Array<UInt8> = Array<UInt8>(0, item:0)
            aesUnWrapEncrypt(keyB, offset_8, outResultD, outAndInD)
            @Expect(outResultD, password_16)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)

        /***** 解密时的输出16 输入24 输出数组不为空 ******/
        var outAndInE: Array<UInt8> = Array<UInt8>(password_16.size + 8, item:0) 
        aesWrapEncrypt(keyA, offset_8, outAndInE, password_16)
        var outResultE: Array<UInt8> = "中文字符中文字符".toUtf8Array() 
        aesUnWrapEncrypt(keyB, offset_8, outResultE, outAndInE)
        //left: [49, 50, 51, 52, 53, 54, 55, 56, 97, 98, 99, 100, 101, 102, 103, 104, 150, 135, 229, 173, 151, 231, 172, 166]
        //right: [49, 50, 51, 52, 53, 54, 55, 56, 97, 98, 99, 100, 101, 102, 103, 104]
        @Expect(outResultE != password_16)
    }
}