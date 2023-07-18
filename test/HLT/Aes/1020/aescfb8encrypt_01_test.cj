//3rd_party_lib:crypto4cj/build/crypto4cj
//dependence:common.cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import aescj.*
from crypto4cj import utils.*

from encoding import base64.*
from std import collection.*
from std import unicode.*

/*
 * 方法: func aesCfb8Encrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>, enc: Int32)
 *
 * 参数 inside - 输入数据,长度任意
 * 参数 outside - 输出数据,长度与输入数据相等
 * 参数 key - AESKEY
 * 参数 ivec - 可读写的一块内存。长度必须是16字节
 * 参数 enc - 加解密参数,加密:AES_ENCRYPT = 1,解密:AES_DECRYPT = 0
 */
@Test
public class AesCfb8EncryptTestA {
    // 验证: inside: Array<UInt8>
    @TestCase
    public func aes_test_010():Unit{
        var flag = false
        aesSetEncryptKey(userKey, 128 ,key) // 处理加密方法的密钥, 输出到key中,加解密方法相同
       
        /***** 输入长度为0字符串 ******/
        var outAndInA: Array<UInt8> = Array<UInt8>(password_0.size, item:0) // 加密时的输出/解密时的输入
        var outResultA: Array<UInt8> = Array<UInt8>(outAndInA.size, item:0) // 解密时的输出
        try {
            aesCfb8Encrypt(password_0, outAndInA, key, offset_16, 1) // 加密
            aesCfb8Encrypt(outAndInA, outResultA, key, offset_16, 0) // 解密
            @Expect(outResultA, password_0) // 验证解密后的密码是否正确
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)

        /***** 输入长度为1字符串 ******/
        var outAndInB: Array<UInt8> = Array<UInt8>(password_1.size, item:0) 
        var outResultB: Array<UInt8> = Array<UInt8>(outAndInB.size, item:0)
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(password_1, outAndInB, key, offset_16, 1)
        println(toBase64String(outAndInB))
        @Assert(toBase64String(outAndInB), "+A==")
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(outAndInB, outResultB, key, offset_16, 0)
        @Expect(outResultB, password_1)

        /***** 输入长度为8字符串 ******/
        var outAndInC: Array<UInt8> = Array<UInt8>(password_8.size, item:0) 
        var outResultC: Array<UInt8> = Array<UInt8>(outAndInC.size, item:0)
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(password_8, outAndInC, key, offset_16, 1)
        println(toBase64String(outAndInC))
        @Assert(toBase64String(outAndInC), "qD2Z5N67qPY=")
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(outAndInC, outResultC, key, offset_16, 0)
        @Expect(outResultC, password_8)

        /***** 输入中文 ******/
        var outAndInD: Array<UInt8> = Array<UInt8>(password_zh_24.size, item:0) 
        var outResultD: Array<UInt8> = Array<UInt8>(outAndInD.size, item:0)
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(password_zh_24, outAndInD, key, offset_16, 1)
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(outAndInD, outResultD, key, offset_16, 0)
        @Expect(outResultD, password_zh_24)

        /***** 输入长度为8的特殊符号 ******/
        var outAndInE: Array<UInt8> = Array<UInt8>(password_charC_8.size, item:0) 
        var outResultE: Array<UInt8> = Array<UInt8>(outAndInE.size, item:0)
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(password_charC_8, outAndInE, key, offset_16, 1)
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(outAndInE, outResultE, key, offset_16, 0)
        @Expect(outResultE, password_charC_8)

        /***** 输入长度为16的特殊符号 ******/
        var outAndInF: Array<UInt8> = Array<UInt8>(password_charB_16.size, item:0) 
        var outResultF: Array<UInt8> = Array<UInt8>(outAndInF.size, item:0)
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(password_charB_16, outAndInF, key, offset_16, 1)
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(outAndInF, outResultF, key, offset_16, 0)
        @Expect(outResultF, password_charB_16)

        /***** 输入长度为32的特殊符号 ******/
        var outAndInG: Array<UInt8> = Array<UInt8>(password_charA_32.size, item:0) 
        var outResultG: Array<UInt8> = Array<UInt8>(outAndInG.size, item:0)
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(password_charA_32, outAndInG, key, offset_16, 1)
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(outAndInG, outResultG, key, offset_16, 0)
        @Expect(outResultG, password_charA_32)
    }

    // 验证: outside: Array<UInt8>
    @TestCase
    public func aes_test_011():Unit{
        var flag = false
        aesSetEncryptKey(userKey, 128 ,key) // 处理加密方法的密钥, 输出到key中,加解密方法相同

        /***** 长度为8,输入长度为8 ******/
        var outAndInA: Array<UInt8> = Array<UInt8>(password_8.size, item:0) // 加密时的输出/解密时的输入
        var outResultA: Array<UInt8> = Array<UInt8>(outAndInA.size, item:0) // 解密时的输出
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(password_8, outAndInA, key, offset_16, 1) // 加密
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(outAndInA, outResultA, key, offset_16, 0) // 解密
        @Expect(outResultA, password_8) // 验证解密后的密码是否正确

        /***** 长度为1,输入长度为1 ******/
        var outAndInB: Array<UInt8> = Array<UInt8>(password_1.size, item:0) 
        var outResultB: Array<UInt8> = Array<UInt8>(outAndInB.size, item:0)
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(password_1, outAndInB, key, offset_16, 1)
        offset_16 = "abcdefghijklmn12".toUtf8Array()
        aesCfb8Encrypt(outAndInB, outResultB, key, offset_16, 0)
        @Expect(outResultB, password_1)

        /***** 长度为0,输入长度为0 ******/
        var outAndInC: Array<UInt8> = Array<UInt8>(password_0.size, item:0) 
        var outResultC: Array<UInt8> = Array<UInt8>(outAndInC.size, item:0)
        flag = false
        try {
            offset_16 = "abcdefghijklmn12".toUtf8Array()
            aesCfb8Encrypt(password_0, outAndInC, key, offset_16, 1)
            offset_16 = "abcdefghijklmn12".toUtf8Array()
            aesCfb8Encrypt(outAndInC, outResultC, key, offset_16, 0)
            @Expect(outResultC, password_0)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)

        /***** 长度为16,输入长度为8 ******/
        var outAndInD: Array<UInt8> = Array<UInt8>(password_8.size, item:0) 
        var outResultD: Array<UInt8> = Array<UInt8>(outAndInD.size + 8, item:0)
        flag = false
        try {
            offset_16 = "abcdefghijklmn12".toUtf8Array()
            aesCfb8Encrypt(password_8, outAndInD, key, offset_16, 1)
            offset_16 = "abcdefghijklmn12".toUtf8Array()
            aesCfb8Encrypt(outAndInD, outResultD, key, offset_16, 0)
            @Expect(outResultD, password_8)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
    }
}