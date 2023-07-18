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
 * 方法: func aesIgeEncrypt(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY, ivec: Array<UInt8>, enc: Int32)
 * 
 * 参数 inside - 输入数据,长度任意
 * 参数 outside - 输出数据,长度与输入数据相等
 * 参数 key - AESKEY
 * 参数 ivec - 可读写的一块内存。长度必须是16字节。
 * 参数 enc - 加解密参数,加密:AES_ENCRYPT = 1, 解密:AES_DECRYPT = 0
 */
@Test
public class AesIgeEncryptTestA {
    // 验证: inside: Array<UInt8>
    @TestCase
    public func aes_test_018():Unit{
        aesSetEncryptKey(userKey, 128 ,keyA) // 处理加密方法的密钥, 输出到key中
        aesSetDecryptKey(userKey, 128, keyB) // 处理解密方法的密钥, 输出到key中
        var flag = false

        /***** 输入长度为16字符串 ******/
        var outAndInA: Array<UInt8> = Array<UInt8>(password_16.size, item:0) // 加密时的输出/解密时的输入
        var outResultA: Array<UInt8> = Array<UInt8>(outAndInA.size, item:0) // 解密时的输出
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(password_16, outAndInA, keyA, offset_32, 1) // 加密
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outAndInA, outResultA, keyB, offset_32, 0) // 解密
        @Expect(outResultA, password_16) // 验证解密后的密码是否正确

        /***** 输入长度为16中文: 中文字符无法转换成16,4个字占12位,最小可用位数为48 ******/
        var outAndInB: Array<UInt8> = Array<UInt8>(password_zh_12.size, item:0) 
        var outResultB: Array<UInt8> = Array<UInt8>(outAndInB.size, item:0)
        try {
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(password_zh_12, outAndInB, keyA, offset_32, 1)
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(outAndInB, outResultB, keyB, offset_32, 0)
            @Expect(outResultB, password_zh_12)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)

        /***** 输入长度为16特殊字符 ******/
        var outAndInC: Array<UInt8> = Array<UInt8>(password_charA_16.size, item:0) 
        var outResultC: Array<UInt8> = Array<UInt8>(outAndInC.size, item:0)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(password_charA_16, outAndInC, keyA, offset_32, 1)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outAndInC, outResultC, keyB, offset_32, 0)
        @Expect(outResultC, password_charA_16)

        var outAndInD: Array<UInt8> = Array<UInt8>(password_charB_16.size, item:0) 
        var outResultD: Array<UInt8> = Array<UInt8>(outAndInD.size, item:0)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(password_charB_16, outAndInD, keyA, offset_32, 1)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outAndInD, outResultD, keyB, offset_32, 0)
        @Expect(outResultD, password_charB_16)
        
        var outAndInE: Array<UInt8> = Array<UInt8>(password_charC_16.size, item:0) 
        var outResultE: Array<UInt8> = Array<UInt8>(outAndInE.size, item:0)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(password_charC_16, outAndInE, keyA, offset_32, 1)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outAndInE, outResultE, keyB, offset_32, 0)
        @Expect(outResultE, password_charC_16)

        /***** 输入长度为0 ******/
        var outAndInF: Array<UInt8> = Array<UInt8>(password_0.size, item:0) 
        var outResultF: Array<UInt8> = Array<UInt8>(outAndInF.size, item:0)
        flag = false
        try {
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(password_0, outAndInF, keyA, offset_32, 0)
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(outAndInF, outResultF, keyB, offset_32, 0)
            @Expect(outResultF, password_0)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
    }

    // 验证: inside: Array<UInt8>
    @TestCase
    public func aes_test_019():Unit{
        aesSetEncryptKey(userKey, 128 ,keyA) // 处理加密方法的密钥, 输出到key中
        aesSetDecryptKey(userKey, 128, keyB) // 处理解密方法的密钥, 输出到key中
        var flag = false

        /***** 输入长度为32字符串 ******/
        var outAndInA: Array<UInt8> = Array<UInt8>(password_32.size, item:0) // 加密时的输出/解密时的输入
        var outResultA: Array<UInt8> = Array<UInt8>(outAndInA.size, item:0) // 解密时的输出
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(password_32, outAndInA, keyA, offset_32, 1) // 加密
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outAndInA, outResultA, keyB, offset_32, 0) // 解密
        @Assert(outResultA, password_32) // 验证解密后的密码是否正确

        /***** 输入长度为16中文: 中文字符无法转换成16,4个字占12位,最小可用位数为48 ******/
        var outAndInB: Array<UInt8> = Array<UInt8>(password_zh_48.size, item:0) 
        var outResultB: Array<UInt8> = Array<UInt8>(outAndInB.size, item:0)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(password_zh_48, outAndInB, keyA, offset_32, 1)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outAndInB, outResultB, keyB, offset_32, 0)
        @Assert(outResultB, password_zh_48)

        /***** 输入长度为32特殊字符 ******/
        var outAndInC: Array<UInt8> = Array<UInt8>(password_charA_32.size, item:0) 
        var outResultC: Array<UInt8> = Array<UInt8>(outAndInC.size, item:0)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(password_charA_32, outAndInC, keyA, offset_32, 1)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outAndInC, outResultC, keyB, offset_32, 0)
        @Assert(outResultC, password_charA_32)

        var outAndInD: Array<UInt8> = Array<UInt8>(password_charB_32.size, item:0) 
        var outResultD: Array<UInt8> = Array<UInt8>(outAndInD.size, item:0)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(password_charB_32, outAndInD, keyA, offset_32, 1)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outAndInD, outResultD, keyB, offset_32, 0)
        @Assert(outResultD, password_charB_32)

        /***** 输入长度为15字符串 ******/
        var outAndInE: Array<UInt8> = Array<UInt8>(password_17.size, item:0) 
        var outResultE: Array<UInt8> = Array<UInt8>(outAndInE.size, item:0)
        try {
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(password_17, outAndInE, keyA, offset_32, 1)
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(outAndInE, outResultE, keyB, offset_32, 0)
            @Assert(outResultE, password_17)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Assert(flag)
    }

    // 验证: outside: Array<UInt8>
    @TestCase
    public func aes_test_020():Unit{
        aesSetEncryptKey(userKey, 128 ,keyA) // 处理加密方法的密钥, 输出到key中
        aesSetDecryptKey(userKey, 128, keyB) // 处理解密方法的密钥, 输出到key中
        var flag = false

        /***** 加密时的输出16 输入16 ******/
        var outAndInA: Array<UInt8> = Array<UInt8>(password_16.size, item:0) // 加密时的输出/解密时的输入
        var outResultA: Array<UInt8> = Array<UInt8>(outAndInA.size, item:0) // 解密时的输出
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(password_16, outAndInA, keyA, offset_32, 1) // 加密
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outAndInA, outResultA, keyB, offset_32, 0) // 解密
        @Assert(outResultA, password_16) // 验证解密后的密码是否正确

        /***** 加密时的输出32 输入32 ******/
        var outAndInB: Array<UInt8> = Array<UInt8>(password_32.size, item:0) 
        var outResultB: Array<UInt8> = Array<UInt8>(outAndInB.size, item:0)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(password_32, outAndInB, keyA, offset_32, 1)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outAndInB, outResultB, keyB, offset_32, 0)
        @Assert(outResultB, password_32)

        /***** 加密时的输出32 输入16 ******/
        var outAndInC: Array<UInt8> = Array<UInt8>(password_16.size, item:0) 
        var outResultC: Array<UInt8> = Array<UInt8>(outAndInC.size + 16, item:0)
        try {
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(password_16, outAndInC, keyA, offset_32, 1)
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(outAndInC, outResultC, keyB, offset_32, 0)
            @Assert(outResultC, password_16)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Assert(flag)

        /***** 加密时的输出0 输入16 ******/
        flag = false
        var outAndInD: Array<UInt8> = Array<UInt8>(password_0.size, item:0) 
        var outResultD: Array<UInt8> = Array<UInt8>(outAndInD.size, item:0)
        try {
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(password_0, outAndInD, keyA, offset_32, 1)
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(outAndInD, outResultD, keyB, offset_32, 0)
            @Assert(outResultD, password_0)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Assert(flag)

        /***** 加密时的输出16 输入16 输出数组不为空 ******/
        var outAndInE: Array<UInt8> = Array<UInt8>(password_charC_16.size, item:0) 
        var outResultE: Array<UInt8> = "qwertyuiopasdfgh".toUtf8Array()
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(password_charC_16, outAndInE, keyA, offset_32, 1)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outAndInE, outResultE, keyB, offset_32, 0)
        @Assert(outResultE, password_charC_16)
    }
}