//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import rsacj.*
from std import os.posix.*
from cryptocj import utils.*
from std import collection.*

/**
 * 验证 空结构创建、生成密钥和获取密钥信息
 * public func rsaNew(): RSA 生成一个RSA数据结构
 * public func rsaGenerateKey(rsa: RSA, bits: Int32): Unit 根据密钥参数生成公私钥
 * public func rsaFree(rsa: RSA): Unit  释放RSA数据结构
 * public func rsaSize(rsa: RSA): Int32 获取RSA密钥长度的字节数
 * public func rsaCheckKey(key: RSA): Int32  验证RSA密钥
 *
 * 验证 公钥加密后 公钥解密和私钥解密
 * public func rsaPublicEncrypt(flen: Int32, inside: Array<UInt8>, outside: Array<UInt8>, rsa: RSA, padding: PADDING): Int32 RSA公钥加密
 * public func rsaPublicDecrypt(flen: Int32, inside: Array<UInt8>, outside: Array<UInt8>, rsa: RSA, padding: PADDING): Int32 RSA公钥解密
 * public func rsaPrivateEncrypt(flen: Int32, inside: Array<UInt8>, outside: Array<UInt8>, rsa: RSA, padding: PADDING): Int32 RSA私钥加密
 * public func rsaPrivateDecrypt(flen: Int32, inside: Array<UInt8>, outside: Array<UInt8>, rsa: RSA, padding: PADDING): Int32 RSA私钥解密
 *
 **/
@Test
public class RSATestA {
    var flag = false
    // 验证: 创建-获取数值-释放  创建-释放-释放 
    // 验证: public func rsaGenerateKey(rsa: RSA, bits: Int32): Unit 根据密钥参数生成公私钥 //??bits最小值512
    // 1.512  2.640  3.1234567  4.-512
    // 验证: public func rsaCheckKey(key: RSA): Int32 验证RSA密钥
    // 1.未生成公私钥的rsa返回0 2.正常生成公私钥的rsa返回1 
    @TestCase
    public func rsa_test_001():Unit{
        var rsa_00:RSA = rsaNew()
        rsaFree(rsa_00)

        //已经释放的RSA不能再赋值或者释放, 会编译报错

        var rsa_01:RSA = rsaNew()
        rsaGenerateKey(rsa_01, 512)
        @Expect(rsaCheckKey(rsa_01), 1)
        @Expect(rsaSize(rsa_01)*8, 512)

        var rsa_02:RSA = rsaNew()
        rsaGenerateKey(rsa_02, 640)
        @Expect(rsaCheckKey(rsa_02), 1)
        @Expect(rsaSize(rsa_02)*8, 640)

        // 1234567设置之后, 运行卡住
        // -512设置之后, 编译报错

        var rsa_03:RSA = rsaNew()
        @Expect(rsaCheckKey(rsa_03), 0)

        var rsa_04:RSA = rsaNew()
        rsaGenerateKey(rsa_04, 512)
        @Expect(rsaCheckKey(rsa_04), 1) 

        var rsa_05:RSA = rsaNew()
        rsaGenerateKey(rsa_05, 5120)
        @Expect(rsaCheckKey(rsa_05), 1) //生成速度会比较慢
    }
    
    // 验证: 公钥加密私钥解密基础使用
    @TestCase
    public func rsa_test_002():Unit{
        var rsa_01:RSA = rsaNew()
        rsaGenerateKey(rsa_01, 1024)
        var input_string_01 = "12345678abcdefgh12345678abcdefgh"
        var input_array_01 = input_string_01.toUtf8Array()
        var len_01:Int32 = rsaSize(rsa_01)
        var encrypt_out_text_01: Array<UInt8> = Array<UInt8>(Int64(len_01), item: 0) 
        let encrypt_length_01 = rsaPublicEncrypt(RSA_PKCS1_PADDING.getFlen(len_01), input_array_01, encrypt_out_text_01, rsa_01, RSA_PKCS1_PADDING) 
        var decrypt_out_text_01: Array<UInt8> = Array<UInt8>(Int64(len_01), item: 0) 
        var decrypt_length_01 = rsaPrivateDecrypt(encrypt_length_01, encrypt_out_text_01, decrypt_out_text_01, rsa_01, RSA_PKCS1_PADDING)
        var out_string_01: String = unsafe{ String.fromUtf8Unchecked(decrypt_out_text_01).slice(0, Int64(input_array_01.size))}
        @Expect(input_string_01, out_string_01)

        var rsa_02:RSA = rsaNew()
        rsaGenerateKey(rsa_02, 1024)
        var input_string_02 = "12345678abcdefgh12345678abcdefgh"
        var input_array_02 = input_string_02.toUtf8Array()
        var len_02:Int32 = rsaSize(rsa_02)
        var encrypt_out_text_02: Array<UInt8> = Array<UInt8>(Int64(len_02), item: 0) 
        let encrypt_length_02 = rsaPublicEncrypt(RSA_NO_PADDING.getFlen(len_02), input_array_02, encrypt_out_text_02, rsa_02, RSA_NO_PADDING) 
        var decrypt_out_text_02: Array<UInt8> = Array<UInt8>(Int64(len_02), item: 0) 
        var decrypt_length_02 = rsaPrivateDecrypt(encrypt_length_02, encrypt_out_text_02, decrypt_out_text_02, rsa_02, RSA_NO_PADDING)
        var out_string_02: String = unsafe{ String.fromUtf8Unchecked(decrypt_out_text_02).slice(0, Int64(input_array_02.size))}
        @Expect(input_string_02, out_string_02)
    }

    // 验证: 公钥加密后 私钥解密
    // 验证flen和inside: 1.明文数据小于单次加密长度  2.明文数据等于单次加密长度  3.明文数据大于单次加密长度 4.空数据  5.从文件中读取的数据
    // 验证padding: 1.RSA_NO_PADDING  2.RSA_PKCS1_PADDING  3.RSA_X931_PADDING
    // rsa为正常512位密钥
    @TestCase
    public func rsa_test_003():Unit{
        var rsa_01:RSA = rsaNew()
        rsaGenerateKey(rsa_01, 512)
        @Expect(rsaCheckKey(rsa_01), 1)
        @Expect(rsaSize(rsa_01)*8, 512 )
        @Expect(RSA_NO_PADDING.getFlen(rsaSize(rsa_01)), 64)
        var input_string_01 = "abcdefgh12345678"
        var input_array_01 = input_string_01.toUtf8Array()
        var pub_encrypt_01:Array<UInt8> = pubEncrypt(input_array_01, rsa_01, RSA_NO_PADDING)
        var pri_decrypt_01:Array<UInt8> = priDecrypt(pub_encrypt_01, rsa_01, RSA_NO_PADDING, input_array_01.size)
        var pri_decrypt_string_01: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_01) }
        @Expect(input_string_01, pri_decrypt_string_01)

        var rsa_02:RSA = rsaNew()
        rsaGenerateKey(rsa_02, 512)
        @Expect(rsaCheckKey(rsa_02), 1)
        @Expect(rsaSize(rsa_02)*8, 512 )
        @Expect(RSA_NO_PADDING.getFlen(rsaSize(rsa_02)), 64)
        var input_string_02 = "64-defgh12345678abcdefgh12345678abcdefgh12345678abcdefgh12345-64"
        var input_array_02 = input_string_02.toUtf8Array()
        var pub_encrypt_02:Array<UInt8> = pubEncrypt(input_array_02, rsa_02, RSA_NO_PADDING)
        var pri_decrypt_02:Array<UInt8> = priDecrypt(pub_encrypt_02, rsa_02, RSA_NO_PADDING, input_array_02.size)
        var pri_decrypt_string_02: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_02) }
        @Expect(input_string_02, pri_decrypt_string_02)

        var rsa_03:RSA = rsaNew()
        rsaGenerateKey(rsa_03, 512)
        @Expect(rsaCheckKey(rsa_03), 1)
        @Expect(rsaSize(rsa_03)*8, 512 )
        @Expect(RSA_NO_PADDING.getFlen(rsaSize(rsa_03)), 64)
        var input_string_03 = "81-defgh12345678abcdefgh12345678abcdefgh12345678abcdefgh12345678abcdefgh123456-81"
        var input_array_03 = input_string_03.toUtf8Array()
        var pub_encrypt_03:Array<UInt8> = pubEncrypt(input_array_03, rsa_03, RSA_NO_PADDING)
        var pri_decrypt_03:Array<UInt8> = priDecrypt(pub_encrypt_03, rsa_03, RSA_NO_PADDING, input_array_03.size)
        var pri_decrypt_string_03: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_03) }
        @Expect(input_string_03, pri_decrypt_string_03)
    }

    // 验证: 公钥加密后 私钥解密
    // 验证flen和inside: 1.明文数据小于单次加密长度  2.明文数据等于单次加密长度  3.明文数据大于单次加密长度 4.空数据  5.从文件中读取的数据
    // 验证padding: 1.RSA_NO_PADDING  2.RSA_PKCS1_PADDING  3.RSA_X931_PADDING
    // rsa为正常512位密钥
    @TestCase
    public func rsa_test_004():Unit{
        var rsa_01:RSA = rsaNew()
        rsaGenerateKey(rsa_01, 512)
        @Expect(rsaCheckKey(rsa_01), 1)
        @Expect(rsaSize(rsa_01)*8, 512 )
        @Expect(RSA_PKCS1_PADDING.getFlen(rsaSize(rsa_01)), 53)
        var input_string_01 = "abcdefgh12345678"
        var input_array_01 = input_string_01.toUtf8Array()
        var pub_encrypt_01:Array<UInt8> = pubEncrypt(input_array_01, rsa_01, RSA_PKCS1_PADDING)
        var pri_decrypt_01:Array<UInt8> = priDecrypt(pub_encrypt_01, rsa_01, RSA_PKCS1_PADDING, input_array_01.size)
        var pri_decrypt_string_01: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_01) }
        @Expect(input_string_01, pri_decrypt_string_01)

        var rsa_02:RSA = rsaNew()
        rsaGenerateKey(rsa_02, 512)
        @Expect(rsaCheckKey(rsa_02), 1)
        @Expect(rsaSize(rsa_02)*8, 512 )
        @Expect(RSA_PKCS1_PADDING.getFlen(rsaSize(rsa_02)), 53)
        var input_string_02 = "64-defgh12345678abcdefgh12345678abcdefgh12345678abcdefgh12345-64"
        var input_array_02 = input_string_02.toUtf8Array()
        var pub_encrypt_02:Array<UInt8> = pubEncrypt(input_array_02, rsa_02, RSA_PKCS1_PADDING)
        var pri_decrypt_02:Array<UInt8> = priDecrypt(pub_encrypt_02, rsa_02, RSA_PKCS1_PADDING, input_array_02.size)
        var pri_decrypt_string_02: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_02) }
        @Expect(input_string_02, pri_decrypt_string_02)

        var rsa_03:RSA = rsaNew()
        rsaGenerateKey(rsa_03, 512)
        @Expect(rsaCheckKey(rsa_03), 1)
        @Expect(rsaSize(rsa_03)*8, 512 )
        @Expect(RSA_PKCS1_PADDING.getFlen(rsaSize(rsa_03)), 53)
        var input_string_03 = "81-defgh12345678abcdefgh12345678abcdefgh12345678abcdefgh12345678abcdefgh123456-81"
        var input_array_03 = input_string_03.toUtf8Array()
        var pub_encrypt_03:Array<UInt8> = pubEncrypt(input_array_03, rsa_03, RSA_PKCS1_PADDING)
        var pri_decrypt_03:Array<UInt8> = priDecrypt(pub_encrypt_03, rsa_03, RSA_PKCS1_PADDING, input_array_03.size)
        var pri_decrypt_string_03: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_03) }
        @Expect(input_string_03, pri_decrypt_string_03)
    }

    // 验证: 公钥加密后 私钥解密
    // 验证flen和inside: 1.明文数据小于单次加密长度  2.明文数据等于单次加密长度  3.明文数据大于单次加密长度 4.空数据  5.从文件中读取的数据
    // 验证padding: 1.RSA_NO_PADDING  2.RSA_PKCS1_PADDING  3.RSA_X931_PADDING
    // rsa为正常512位密钥
    // RSA_X931_PADDING 模式无法公钥加密, 会报错
    @TestCase
    public func rsa_test_005():Unit{
        var rsa_01:RSA = rsaNew()
        rsaGenerateKey(rsa_01, 512)
        @Expect(rsaCheckKey(rsa_01), 1)
        @Expect(rsaSize(rsa_01)*8, 512 )
        @Expect(RSA_X931_PADDING.getFlen(rsaSize(rsa_01)), 62)
        var input_string_01 = "abcdefgh12345678"
        var input_array_01 = input_string_01.toUtf8Array()
        flag = false
        try {
            var pub_encrypt_01:Array<UInt8> = pubEncrypt(input_array_01, rsa_01, RSA_X931_PADDING)
        } catch (e: CryptoException) {
            if(e.toString().contains("RSA_public_encrypt_c error")) {
                flag = true
            }
        }
        @Expect(flag)
    }

    // 验证: 公钥加密后 私钥解密
    // 验证rsa: 1.正常512位rsa  2.未生成公私钥参数的rsa  3.加解密使用不同的rsa 4.正常800位的rsa
    @TestCase
    public func rsa_test_006():Unit{
        var rsa_01:RSA = rsaNew()
        rsaGenerateKey(rsa_01, 512)
        @Expect(rsaCheckKey(rsa_01), 1)
        @Expect(rsaSize(rsa_01)*8, 512 )
        @Expect(RSA_NO_PADDING.getFlen(rsaSize(rsa_01)), 64)
        var input_string_01 = "abcdefgh12345678"
        var input_array_01 = input_string_01.toUtf8Array()
        var pub_encrypt_01:Array<UInt8> = pubEncrypt(input_array_01, rsa_01, RSA_NO_PADDING)
        var pri_decrypt_01:Array<UInt8> = priDecrypt(pub_encrypt_01, rsa_01, RSA_NO_PADDING, input_array_01.size)
        var pri_decrypt_string_01: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_01) }
        @Expect(input_string_01, pri_decrypt_string_01)

        // 未生成公私钥参数的rsa 编译报错
        
        // 加解密使用不同的rsa, 可以解析出结果, 但和明文值不同, 并且大概率是无法转换成字符串的
        var rsa_03_1:RSA = rsaNew()
        rsaGenerateKey(rsa_03_1, 512)
        @Expect(rsaCheckKey(rsa_03_1), 1)
        @Expect(rsaSize(rsa_03_1)*8, 512 )
        @Expect(RSA_NO_PADDING.getFlen(rsaSize(rsa_03_1)), 64)
        var rsa_03_2:RSA = rsaNew()
        rsaGenerateKey(rsa_03_2, 512)
        @Expect(rsaCheckKey(rsa_03_2), 1)
        @Expect(rsaSize(rsa_03_2)*8, 512 )
        @Expect(RSA_NO_PADDING.getFlen(rsaSize(rsa_03_2)), 64)
        var input_string_03 = "abcdefgh12345678"
        var input_array_03 = input_string_03.toUtf8Array()
        var pub_encrypt_03:Array<UInt8> = pubEncrypt(input_array_03, rsa_03_1, RSA_NO_PADDING)

        flag = false
        try {
            var pri_decrypt_03:Array<UInt8> = priDecrypt(pub_encrypt_03, rsa_03_2, RSA_NO_PADDING, input_array_03.size)
            for (i in 0..input_array_03.size) {
                if(input_array_03[i] != pri_decrypt_03[i]){
                    flag = true
                    break
                }
            }
        } catch (e: Exception) {
            if(e.toString().contains("RSA_private_decrypt_c error")) {
                flag = true
            }
        }
        @Expect(flag)

        var rsa_04:RSA = rsaNew()
        rsaGenerateKey(rsa_04, 800)
        @Expect(rsaCheckKey(rsa_04), 1)
        @Expect(rsaSize(rsa_04)*8, 800 )
        @Expect(RSA_NO_PADDING.getFlen(rsaSize(rsa_04)), 100)
        var input_string_04 = "abcdefgh12345678"
        var input_array_04 = input_string_04.toUtf8Array()
        var pub_encrypt_04:Array<UInt8> = pubEncrypt(input_array_04, rsa_04, RSA_NO_PADDING)
        var pri_decrypt_04:Array<UInt8> = priDecrypt(pub_encrypt_04, rsa_04, RSA_NO_PADDING, input_array_04.size)
        var pri_decrypt_string_04: String = unsafe{ String.fromUtf8Unchecked(pri_decrypt_04) }
        @Expect(input_string_04, pri_decrypt_string_04)
    }


    // 公钥加密方法: 
    // 入参: inside_data 要加密的明文  rsa RSA  paddingType 加密解密填充模型
    // 返回值: 加密后的文本Array<UInt8> 
    func pubEncrypt(inside_data: Array<UInt8>,  rsa: RSA, paddingType: PADDING): Array<UInt8> {
        var result_text = ArrayList<UInt8>() // 返回值存放
        let len: Int32 = rsaSize(rsa) // 获取RSA单次可以处理的数据的最大长度
        let block_len = paddingType.getFlen(len) // 通过RSA单次可以处理的数据的最大长度, 获取填充模型单次加密数据的最大长度
        var tmp_text: Array<UInt8> = Array<UInt8>(Int64(len), item: 0) // 存放分段的明文加密后的数据
        var pos: Int64 = 0 // 当前读取的明文的位置
        //var result: Int64 = 0 // 当前分段明文加密后的长度
        var tmp_str = Array<UInt8>() // 存放分段的明文数据

        // 对数据进行分段加密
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
            // 进行加密, result表示加密后的密文长度
            var result = rsaPublicEncrypt(block_len, tmp_str, tmp_text, rsa, paddingType) 
            if (result >= 0) { // 返回值大于或等于0, 表示加密成功, 将本段密文存放到返回值中
                result_text.appendAll(tmp_text) 
            }
            pos += Int64(block_len) // 调整当前读取位置
        }
        return result_text.toArray()
    }

    // 私钥解密方法
    // 入参: inside_data 要解密的密文  rsa RSA  paddingType 加密解密填充模型 length 原来的明文长度
    // 返回值: 加密后的文本Array<UInt8>
    func priDecrypt(inside_data: Array<UInt8>,  rsa: RSA, paddingType: PADDING, length: Int64): Array<UInt8> {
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
            result = rsaPrivateDecrypt(len, tmp_str, tmp_text, rsa, paddingType) // 进行加密, result表示加密后的密文长度
            if (result >= 0) { // 返回值大于或等于0, 表示加密成功, 将本段密文存放到返回值中
                result_text.appendAll(tmp_text.slice(0, Int64(result))) 
            }
            pos += Int64(len) // 调整当前读取位置
        }
        return result_text.toArray().slice(0, length)
    }
}