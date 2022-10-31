//3rd_party_lib:cryptocj/build/cryptocj
//dependence:common.cj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import aescj.*
from cryptocj import utils.*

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
public class AesIgeEncryptTestB {
    // 验证: key: AESKEY
    @TestCase
    public func aes_test_021():Unit{
        /***** 一次加密一次解密  *******/
        var outAndInA: Array<UInt8> = Array<UInt8>(password_16.size, item:0) // 加密时的输出/解密时的输入
        var outResultA: Array<UInt8> = Array<UInt8>(outAndInA.size, item:0) // 解密时的输出 
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesSetEncryptKey(userKey, 128 ,key) // 处理加密方法的密钥, 输出到key中   
        aesIgeEncrypt(password_16, outAndInA, key, offset_32, 1) // 加密   
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesSetDecryptKey(userKey, 128, key) // 处理解密方法的密钥, 输出到key中    
        aesIgeEncrypt(outAndInA, outResultA, key, offset_32, 0) // 解密   
        @Expect(outResultA, password_16) // 验证解密后的密码是否正确

        /****** 同一个key反复加密  *****/
        var outAndInB_1: Array<UInt8> = Array<UInt8>(password_16.size, item:0) 
        var outResultB_1: Array<UInt8> = Array<UInt8>(outAndInB_1.size, item:0)
        var outAndInB_2: Array<UInt8> = Array<UInt8>(outAndInB_1.size, item:0) 
        var outResultB_2: Array<UInt8> = Array<UInt8>(outAndInB_2.size, item:0)
        var outAndInB_3: Array<UInt8> = Array<UInt8>(outAndInB_2.size, item:0) 
        var outResultB_3: Array<UInt8> = Array<UInt8>(outAndInB_3.size, item:0)
        aesSetEncryptKey(userKey, 128 ,key) 
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(password_16, outAndInB_1, key, offset_32, 1)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outAndInB_1, outAndInB_2, key, offset_32, 1)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outAndInB_2, outAndInB_3, key, offset_32, 1)
        aesSetDecryptKey(userKey, 128, key)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outAndInB_3, outResultB_3, key, offset_32, 0)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outResultB_3, outResultB_2, key, offset_32, 0)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outResultB_2, outResultB_1, key, offset_32, 0)
        @Expect(outResultB_1, password_16)
        
        /***** 不同key反复加密  *******/
        var outAndInC_1: Array<UInt8> = Array<UInt8>(password_16.size, item:0) 
        var outResultC_1: Array<UInt8> = Array<UInt8>(outAndInC_1.size, item:0)
        var outAndInC_2: Array<UInt8> = Array<UInt8>(outAndInC_1.size, item:0) 
        var outResultC_2: Array<UInt8> = Array<UInt8>(outAndInC_2.size, item:0)
        var outAndInC_3: Array<UInt8> = Array<UInt8>(outAndInC_2.size, item:0) 
        var outResultC_3: Array<UInt8> = Array<UInt8>(outAndInC_3.size, item:0)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesSetEncryptKey(userKeyA, 128 ,keyA) 
        aesIgeEncrypt(password_16, outAndInC_1, keyA, offset_32, 1)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesSetEncryptKey(userKeyB, 128 ,keyB) 
        aesIgeEncrypt(outAndInC_1, outAndInC_2, keyB, offset_32, 1)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesSetEncryptKey(userKeyC, 128 ,keyC) 
        aesIgeEncrypt(outAndInC_2, outAndInC_3, keyC, offset_32, 1)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesSetDecryptKey(userKeyC, 128, keyC)
        aesIgeEncrypt(outAndInC_3, outResultC_3, keyC, offset_32, 0)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesSetDecryptKey(userKeyB, 128, keyB)
        aesIgeEncrypt(outResultC_3, outAndInC_2, keyB, offset_32, 0)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesSetDecryptKey(userKeyA, 128, keyA)
        aesIgeEncrypt(outAndInC_2, outResultC_1, keyA, offset_32, 0)
        @Expect(outResultC_1, password_16)
        
        /***** 不同key加密用错误key解密  ******/
        var outAndInD: Array<UInt8> = Array<UInt8>(password_16.size, item:0) 
        var outResultD: Array<UInt8> = Array<UInt8>(outAndInD.size, item:0)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesSetEncryptKey(userKeyA, 128 ,keyA) 
        aesIgeEncrypt(password_16, outAndInD, keyA, offset_32, 1)
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesSetDecryptKey(userKeyB, 128, keyB)
        aesIgeEncrypt(outAndInD, outResultD, keyB, offset_32, 0)
        @Expect(outResultD != password_16)
    }

    // 验证: ivec: Array<UInt8>
    @TestCase
    public func aes_test_022():Unit{  
        aesSetEncryptKey(userKey, 128 ,keyA) // 处理加密方法的密钥, 输出到key中
        aesSetDecryptKey(userKey, 128, keyB) // 处理解密方法的密钥, 输出到key中

        /***** 偏移量长度为32, 输入长度为16 *****/
        var outAndInA: Array<UInt8> = Array<UInt8>(password_16.size, item:0) // 加密时的输出/解密时的输入  
        var outResultA: Array<UInt8> = Array<UInt8>(outAndInA.size, item:0) // 解密时的输出
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(password_16, outAndInA, keyA, offset_32, 1) // 加密   
        offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
        aesIgeEncrypt(outAndInA, outResultA, keyB, offset_32, 0) // 解密  
        @Expect(outResultA, password_16) // 验证解密后的密码是否正确

        /***** 偏移量长度为64, 输入长度为16 *****/
        var flag = false
        var outAndInB: Array<UInt8> = Array<UInt8>(password_16.size, item:0) 
        var outResultB: Array<UInt8> = Array<UInt8>(outAndInB.size, item:0)
        try {
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(password_16, outAndInB, keyA, offset_64, 1)
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(outAndInB, outResultB, keyB, offset_64, 0)
            @Expect(outResultB, password_16)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)

        /***** 偏移量长度为128, 输入长度为32 *****/
        flag = false
        var outAndInC: Array<UInt8> = Array<UInt8>(password_32.size, item:0)  
        var outResultC: Array<UInt8> = Array<UInt8>(outAndInC.size, item:0)
        try {
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(password_16, outAndInC, keyA, offset_128, 1)
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(outAndInC, outResultC, keyB, offset_128, 0)
            @Expect(outResultC, password_16)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)

        /***** 偏移量长度为0, 输入长度为16 *****/
        flag = false
        var outAndInD: Array<UInt8> = Array<UInt8>(password_16.size, item:0) 
        var outResultD: Array<UInt8> = Array<UInt8>(outAndInD.size, item:0)
        try {
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(password_16, outAndInD, keyA, offset_0, 1)
            offset_32 = "123456789abcdefg987654321hijklmn".toUtf8Array()
            aesIgeEncrypt(outAndInD, outResultD, keyB, offset_0, 0)
            @Expect(outResultD, password_16)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)

        /*????没有告警**** 不加密直接解密 *******/
        var outAndInE: Array<UInt8> = Array<UInt8>(password_16.size, item:0) 
        aesSetEncryptKey(userKey, 128 ,key) 
        aesIgeEncrypt(password_16, outAndInE, key, offset_32, 0)   
        @Expect(outAndInE != password_16)
    }
}