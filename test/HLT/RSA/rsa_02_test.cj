//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import rsacj.*
from std import fs.*
from std import os.posix.*
from cryptocj import utils.*
from std import collection.*

/**
 * 验证 私钥加密和公钥解密
 * public func rsaPublicEncrypt(flen: Int32, inside: Array<UInt8>, outside: Array<UInt8>, rsa: RSA, padding: PADDING): Int32 RSA公钥加密
 * public func rsaPublicDecrypt(flen: Int32, inside: Array<UInt8>, outside: Array<UInt8>, rsa: RSA, padding: PADDING): Int32 RSA公钥解密
 * public func rsaPrivateEncrypt(flen: Int32, inside: Array<UInt8>, outside: Array<UInt8>, rsa: RSA, padding: PADDING): Int32 RSA私钥加密
 * public func rsaPrivateDecrypt(flen: Int32, inside: Array<UInt8>, outside: Array<UInt8>, rsa: RSA, padding: PADDING): Int32 RSA私钥解密
 **/
@Test
public class RSATestB {
    var flag = false
    var path: String = getcwd()
    var input_string: String = ""

    // 验证: 私钥加密公钥解密基础使用
    @TestCase
    public func rsa_test_007():Unit{
        var rsa_01:RSA = rsaNew()
        rsaGenerateKey(rsa_01, 1024)
        var input_string_01 = "12345678abcdefgh12345678abcdefgh"
        var input_array_01 = input_string_01.toUtf8Array()
        var len_01:Int32 = rsaSize(rsa_01)
        var encrypt_out_text_01: Array<UInt8> = Array<UInt8>(Int64(len_01), item: 0) 
        let encrypt_length_01 = rsaPrivateEncrypt(RSA_X931_PADDING.getFlen(len_01), input_array_01, encrypt_out_text_01, rsa_01, RSA_X931_PADDING) 
        var decrypt_out_text_01: Array<UInt8> = Array<UInt8>(Int64(len_01), item: 0) 
        var decrypt_length_01 = rsaPublicDecrypt(encrypt_length_01, encrypt_out_text_01, decrypt_out_text_01, rsa_01, RSA_X931_PADDING)
        var out_string_01: String = unsafe{ String.fromUtf8Unchecked(decrypt_out_text_01).slice(0, Int64(input_array_01.size))}
        @Expect(input_string_01, out_string_01)

        var rsa_02:RSA = rsaNew()
        rsaGenerateKey(rsa_02, 1024)
        var input_string_02 = "12345678abcdefgh12345678abcdefgh"
        var input_array_02 = input_string_02.toUtf8Array()
        var len_02:Int32 = rsaSize(rsa_02)
        var encrypt_out_text_02: Array<UInt8> = Array<UInt8>(Int64(len_02), item: 0) 
        let encrypt_length_02 = rsaPrivateEncrypt(RSA_PKCS1_PADDING.getFlen(len_02), input_array_02, encrypt_out_text_02, rsa_02, RSA_PKCS1_PADDING) 
        var decrypt_out_text_02: Array<UInt8> = Array<UInt8>(Int64(len_02), item: 0) 
        var decrypt_length_02 = rsaPublicDecrypt(encrypt_length_02, encrypt_out_text_02, decrypt_out_text_02, rsa_02, RSA_PKCS1_PADDING)
        var out_string_02: String = unsafe{ String.fromUtf8Unchecked(decrypt_out_text_02).slice(0, Int64(input_array_02.size))}
        @Expect(input_string_02, out_string_02)

        var rsa_03:RSA = rsaNew()
        rsaGenerateKey(rsa_03, 1024)
        var input_string_03 = "12345678abcdefgh12345678abcdefgh"
        var input_array_03 = input_string_03.toUtf8Array()
        var len_03:Int32 = rsaSize(rsa_03)
        var encrypt_out_text_03: Array<UInt8> = Array<UInt8>(Int64(len_03), item: 0) 
        let encrypt_length_03 = rsaPrivateEncrypt(RSA_NO_PADDING.getFlen(len_03), input_array_03, encrypt_out_text_03, rsa_03, RSA_NO_PADDING) 
        var decrypt_out_text_03: Array<UInt8> = Array<UInt8>(Int64(len_03), item: 0) 
        var decrypt_length_03 = rsaPublicDecrypt(encrypt_length_03, encrypt_out_text_03, decrypt_out_text_03, rsa_03, RSA_NO_PADDING)
        var out_string_03: String = unsafe{ String.fromUtf8Unchecked(decrypt_out_text_03).slice(0, Int64(input_array_03.size))}
        @Expect(input_string_03, out_string_03)
    }

    // 验证: 私钥加密公钥解密
    // 验证flen和inside: 1.明文数据小于单次加密长度  2.明文数据等于单次加密长度  3.明文数据大于单次加密长度 4.空数据  5.从文件中读取的数据
    // rsa为正常512位密钥, padding为RSA_NO_PADDING
    @TestCase
    public func rsa_test_008():Unit{
        var rsa_01:RSA = rsaNew()
        rsaGenerateKey(rsa_01, 512)
        @Expect(rsaCheckKey(rsa_01), 1)
        @Expect(rsaSize(rsa_01)*8, 512 )
        @Expect(RSA_NO_PADDING.getFlen(rsaSize(rsa_01)), 64)
        var input_string_01 = "abcdefgh12345678"
        var input_array_01 = input_string_01.toUtf8Array()
        var pub_encrypt_01:Array<UInt8> = priEncrypt(input_array_01, rsa_01, RSA_NO_PADDING)
        var pri_decrypt_01:Array<UInt8> = pubDecrypt(pub_encrypt_01, rsa_01, RSA_NO_PADDING, input_array_01.size)
        var pri_decrypt_string_01: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_01) }
        @Expect(input_string_01, pri_decrypt_string_01)

        var rsa_02:RSA = rsaNew()
        rsaGenerateKey(rsa_02, 512)
        @Expect(rsaCheckKey(rsa_02), 1)
        @Expect(rsaSize(rsa_02)*8, 512 )
        @Expect(RSA_NO_PADDING.getFlen(rsaSize(rsa_02)), 64)
        var input_string_02 = "64-defgh12345678abcdefgh12345678abcdefgh12345678abcdefgh12345-64"
        var input_array_02 = input_string_02.toUtf8Array()
        var pub_encrypt_02:Array<UInt8> = priEncrypt(input_array_02, rsa_02, RSA_NO_PADDING)
        var pri_decrypt_02:Array<UInt8> = pubDecrypt(pub_encrypt_02, rsa_02, RSA_NO_PADDING, input_array_02.size)
        var pri_decrypt_string_02: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_02) }
        @Expect(input_string_02, pri_decrypt_string_02)

        var rsa_03:RSA = rsaNew()
        rsaGenerateKey(rsa_03, 512)
        @Expect(rsaCheckKey(rsa_03), 1)
        @Expect(rsaSize(rsa_03)*8, 512 )
        @Expect(RSA_NO_PADDING.getFlen(rsaSize(rsa_03)), 64)
        var input_string_03 = "81-defgh12345678abcdefgh12345678abcdefgh12345678abcdefgh12345678abcdefgh123456-81"
        var input_array_03 = input_string_03.toUtf8Array()
        var pub_encrypt_03:Array<UInt8> = priEncrypt(input_array_03, rsa_03, RSA_NO_PADDING)
        var pri_decrypt_03:Array<UInt8> = pubDecrypt(pub_encrypt_03, rsa_03, RSA_NO_PADDING, input_array_03.size)
        var pri_decrypt_string_03: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_03) }
        @Expect(input_string_03, pri_decrypt_string_03)
    }

    // 验证: 私钥加密公钥解密
    // 验证flen和inside: 1.明文数据小于单次加密长度  2.明文数据等于单次加密长度  3.明文数据大于单次加密长度 4.空数据  5.从文件中读取的数据
    // 验证padding: 1.RSA_NO_PADDING  2.RSA_PKCS1_PADDING  3.RSA_X931_PADDING
    // rsa为正常512位密钥
    @TestCase
    public func rsa_test_009():Unit{
        var rsa_01:RSA = rsaNew()
        rsaGenerateKey(rsa_01, 512)
        @Expect(rsaCheckKey(rsa_01), 1)
        @Expect(rsaSize(rsa_01)*8, 512 )
        @Expect(RSA_PKCS1_PADDING.getFlen(rsaSize(rsa_01)), 53)
        var input_string_01 = "abcdefgh12345678"
        var input_array_01 = input_string_01.toUtf8Array()
        var pub_encrypt_01:Array<UInt8> = priEncrypt(input_array_01, rsa_01, RSA_PKCS1_PADDING)
        var pri_decrypt_01:Array<UInt8> = pubDecrypt(pub_encrypt_01, rsa_01, RSA_PKCS1_PADDING, input_array_01.size)
        var pri_decrypt_string_01: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_01) }
        @Expect(input_string_01, pri_decrypt_string_01)

        var rsa_02:RSA = rsaNew()
        rsaGenerateKey(rsa_02, 512)
        @Expect(rsaCheckKey(rsa_02), 1)
        @Expect(rsaSize(rsa_02)*8, 512 )
        @Expect(RSA_PKCS1_PADDING.getFlen(rsaSize(rsa_02)), 53)
        var input_string_02 = "64-defgh12345678abcdefgh12345678abcdefgh12345678abcdefgh12345-64"
        var input_array_02 = input_string_02.toUtf8Array()
        var pub_encrypt_02:Array<UInt8> = priEncrypt(input_array_02, rsa_02, RSA_PKCS1_PADDING)
        var pri_decrypt_02:Array<UInt8> = pubDecrypt(pub_encrypt_02, rsa_02, RSA_PKCS1_PADDING, input_array_02.size)
        var pri_decrypt_string_02: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_02) }
        @Expect(input_string_02, pri_decrypt_string_02)

        var rsa_03:RSA = rsaNew()
        rsaGenerateKey(rsa_03, 512)
        @Expect(rsaCheckKey(rsa_03), 1)
        @Expect(rsaSize(rsa_03)*8, 512 )
        @Expect(RSA_PKCS1_PADDING.getFlen(rsaSize(rsa_03)), 53)
        var input_string_03 = "81-defgh12345678abcdefgh12345678abcdefgh12345678abcdefgh12345678abcdefgh123456-81"
        var input_array_03 = input_string_03.toUtf8Array()
        var pub_encrypt_03:Array<UInt8> = priEncrypt(input_array_03, rsa_03, RSA_PKCS1_PADDING)
        var pri_decrypt_03:Array<UInt8> = pubDecrypt(pub_encrypt_03, rsa_03, RSA_PKCS1_PADDING, input_array_03.size)
        var pri_decrypt_string_03: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_03) }
        @Expect(input_string_03, pri_decrypt_string_03)
    }

    // 验证: 私钥加密公钥解密
    // 验证flen和inside: 1.明文数据小于单次加密长度  2.明文数据等于单次加密长度  3.明文数据大于单次加密长度 4.空数据  5.从文件中读取的数据
    // 验证padding: 1.RSA_NO_PADDING  2.RSA_PKCS1_PADDING  3.RSA_X931_PADDING
    // rsa为正常512位密钥
    @TestCase
    public func rsa_test_010():Unit{
        var rsa_01:RSA = rsaNew()
        rsaGenerateKey(rsa_01, 512)
        @Expect(rsaCheckKey(rsa_01), 1)
        @Expect(rsaSize(rsa_01)*8, 512 )
        @Expect(RSA_X931_PADDING.getFlen(rsaSize(rsa_01)), 62)
        var input_string_01 = "abcdefgh12345678"
        var input_array_01 = input_string_01.toUtf8Array()
        var pub_encrypt_01:Array<UInt8> = priEncrypt(input_array_01, rsa_01, RSA_X931_PADDING)
        var pri_decrypt_01:Array<UInt8> = pubDecrypt(pub_encrypt_01, rsa_01, RSA_X931_PADDING, input_array_01.size)
        var pri_decrypt_string_01: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_01) }
        @Expect(input_string_01, pri_decrypt_string_01)

        var rsa_02:RSA = rsaNew()
        rsaGenerateKey(rsa_02, 512)
        @Expect(rsaCheckKey(rsa_02), 1)
        @Expect(rsaSize(rsa_02)*8, 512 )
        @Expect(RSA_X931_PADDING.getFlen(rsaSize(rsa_02)), 62)
        var input_string_02 = "64-defgh12345678abcdefgh12345678abcdefgh12345678abcdefgh12345-64"
        var input_array_02 = input_string_02.toUtf8Array()
        var pub_encrypt_02:Array<UInt8> = priEncrypt(input_array_02, rsa_02, RSA_X931_PADDING)
        var pri_decrypt_02:Array<UInt8> = pubDecrypt(pub_encrypt_02, rsa_02, RSA_X931_PADDING, input_array_02.size)
        var pri_decrypt_string_02: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_02) }
        @Expect(input_string_02, pri_decrypt_string_02)

        var rsa_03:RSA = rsaNew()
        rsaGenerateKey(rsa_03, 512)
        @Expect(rsaCheckKey(rsa_03), 1)
        @Expect(rsaSize(rsa_03)*8, 512 )
        @Expect(RSA_X931_PADDING.getFlen(rsaSize(rsa_03)), 62)
        var input_string_03 = "81-defgh12345678abcdefgh12345678abcdefgh12345678abcdefgh12345678abcdefgh123456-81"
        var input_array_03 = input_string_03.toUtf8Array()
        var pub_encrypt_03:Array<UInt8> = priEncrypt(input_array_03, rsa_03, RSA_X931_PADDING)
        var pri_decrypt_03:Array<UInt8> = pubDecrypt(pub_encrypt_03, rsa_03, RSA_X931_PADDING, input_array_03.size)
        var pri_decrypt_string_03: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_03) }
        @Expect(input_string_03, pri_decrypt_string_03)
    }

    // 私钥加密方法
    // 入参: inside_data 要加密的明文  rsa RSA  paddingType 加密解密填充模型
    // 返回值: 加密后的文本Array<UInt8> 
    func priEncrypt(inside_data: Array<UInt8>,  rsa: RSA, paddingType: PADDING): Array<UInt8> {
        var result_text = ArrayList<UInt8>() // 返回值存放
        let len: Int32 = rsaSize(rsa) // 获取RSA单次可以处理的数据的最大长度
        let block_len = paddingType.getFlen(len) // 通过RSA单次可以处理的数据的最大长度, 获取填充模型单次加密数据的最大长度
        var tmp_text: Array<UInt8> = Array<UInt8>(Int64(len), item: 0) // 存放分段的明文加密后的数据
        var pos: Int64 = 0 // 当前读取的明文的位置
        //var result: Int64 = 0 // 当前分段明文加密后的长度
        var tmp_str = Array<UInt8>() // 存放分段的明文数据

        while (pos < inside_data.size) {
            if (pos + Int64(block_len) > inside_data.size) {
                // 如果从当前位置加上单次加密最大长度, 超出了要加密的明文的长度, 要加密的明文就截取pos位置开始到最后
                // 针对明文较少, 可以一次加密完
                tmp_str = inside_data.slice(pos, inside_data.size - pos)
            } else {
                // 如果从当前位置加上单次加密最大长度, 小于要加密的明文的长度, 要加密的明文就截取pos位置开始到单次加密最大长度
                // 针对明文较长, 需要分段加密
                tmp_str = inside_data.slice(pos, Int64(block_len))
            } 
            tmp_text = Array<UInt8>(Int64(len), item: 0) // 存放分段的明文加密后的数据 
            var result = rsaPrivateEncrypt(block_len, tmp_str, tmp_text, rsa, paddingType) // 进行加密, result表示加密后的密文长度
            if (result >= 0) { // 返回值大于或等于0, 表示加密成功, 将本段密文存放到返回值中
                result_text.appendAll(tmp_text) 
            }
            pos += Int64(block_len) // 调整当前读取位置
        }
        return result_text.toArray()
    }

    // 公钥解密方法 
    // 入参: inside_data 要解密的密文  rsa RSA  paddingType 加密解密填充模型 length 原来的明文长度
    // 返回值: 加密后的文本Array<UInt8>
    func pubDecrypt(inside_data: Array<UInt8>,  rsa: RSA, paddingType: PADDING, length: Int64): Array<UInt8> {
        var result_text = ArrayList<UInt8>() // 返回值存放
        let len: Int32 = rsaSize(rsa) // 获取RSA单次处理的最大长度
        //let block_len = paddingType.getFlen(len) // 通过RSA单次可以处理的数据的最大长度, 获取填充模型单次加密数据的最大长度
        var tmp_text: Array<UInt8> = Array<UInt8>(Int64(len), item: 0) // 存放分段的密文解密后的数据
        var pos: Int64 = 0 // 当前读取的密文的位置
        var result: Int32 = 0 // 当前分段明文加密后的长度
        var tmp_str = Array<UInt8>() // 存放分段的密文数据

        // 对密文进行解密
        while (pos < inside_data.size) {
            tmp_str = inside_data.slice(pos, Int64(len)) // 解密可以不用分段
            tmp_text = Array<UInt8>(Int64(len), item: 0) // 存放解密后的数据 
            result = rsaPublicDecrypt(len, tmp_str, tmp_text, rsa, paddingType) // 进行加密, result表示加密后的密文长度
            if (result >= 0) { // 返回值大于或等于0, 表示加密成功, 将本段密文存放到返回值中
                result_text.appendAll(tmp_text.slice(0, Int64(result))) 
            }
            pos += Int64(len) // 调整当前读取位置
        }
        return result_text.toArray().slice(0, length)
    }
}