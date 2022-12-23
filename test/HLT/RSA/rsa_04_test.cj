//3rd_party_lib:cryptocj/build/cryptocj
//data_file:rsa_test_014.txt

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import rsacj.*
from std import fs.*
from std import os.posix.*
from cryptocj import sha1cj.*
from cryptocj import md5cj.*

/**
 * 签名和验证
 * public func rsaSign(types: RsaTypeId, m: Array<UInt8>, m_len: UInt32, sigret: Array<UInt8>, rsa: RSA): (Int32, UInt32) RSA签名
 * public func rsaVerify(types: RsaTypeId, m: Array<UInt8>, m_len: UInt32, sigbuf: Array<UInt8>, siglen: UInt32, rsa: RSA): Int32 RSA签名验证
 **/
@Test
public class RSATestD {

    var flag = false
    var path: String = getcwd()
    var input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,23,54,55,56,57,48,78,89,90]

    // 验证: 签名和验证
    // 验证types: 1.NID_md5  2.NID_sha1  3.NID_md5_sha1  4.签名和验证使用不同类型
    @TestCase
    public func rsa_test_015():Unit{
        let pathName: String = "${path}/rsa_test_014.txt"
        var fileData: File = File(pathName, Open(true, true))
        if (fileData.canRead()) {
            input_string = fileData.readToEnd()
            fileData.close()   
        } else {
            println("open fail")
        }

        /******* 签名类型: NID_md5 | NID_sha1 | NID_md5_sha1  ******/
        // ====== 1 签名: types:NID_sha1  
        // m:正常文本  m_len:签名数据(m)长度  sigret:存放签名后数据 rsa:正常rsa
        var rsa_01 = rsaNew()
        var input_len_01 = input_string.size
        rsaGenerateKey(rsa_01, 512)
        var input_string_sha1 = Array<UInt8>(SHA_DIGEST_LENGTH, item: 0) //计算的摘要
        sha1(input_string, input_string_sha1) // 使用sha1 算法计算摘要
        var sign_ret_01: Array<UInt8> = Array<UInt8>(input_len_01*2, item: 0) //存放签名后的数据, 长度一般设置为原数据长度的2倍
        var (sign_flag_01, sign_len_01) = rsaSign(NID_sha1, input_string_sha1, UInt32(SHA_DIGEST_LENGTH), sign_ret_01, rsa_01)
        @Expect(sign_flag_01, 1) //返回1表示签名成功

        // ====== 1 签名验证: types:NID_sha1 
        // dgst:正常文本  sig:和rsa长度一致  rsa:正常rsa
        var verify_string_sha1 = Array<UInt8>(SHA_DIGEST_LENGTH, item: 0) //计算的摘要
        sha1(input_string, verify_string_sha1)// 使用sha1 算法计算摘要
        var verify_len_01:Int32 = rsaVerify(NID_sha1, verify_string_sha1, UInt32(SHA_DIGEST_LENGTH), sign_ret_01, sign_len_01, rsa_01)
        @Expect(verify_len_01, 1) //返回1表示签名验证成功

        // ====== 2 签名: types:NID_md5
        // m:正常文本  m_len:签名数据(m)长度  sigret:存放签名后数据 rsa:正常rsa
        var rsa_02 = rsaNew()
        var input_len_02 = input_string.size
        rsaGenerateKey(rsa_02, 512)
        var input_string_md5 = Array<UInt8>(SHA_DIGEST_LENGTH, item: 0) //计算的摘要
        md5(input_string, input_string_md5) // 使用md5 算法计算摘要
        var sign_ret_02: Array<UInt8> = Array<UInt8>(input_len_02*2, item: 0) //存放签名后的数据, 长度一般设置为原数据长度的2倍
        var (sign_flag_02, sign_len_02) = rsaSign(NID_md5, input_string_md5, UInt32(SHA_DIGEST_LENGTH), sign_ret_02, rsa_02)
        @Expect(sign_flag_02, 1) //返回1表示签名成功

        // ====== 2 签名验证: types:NID_md5 
        // dgst:正常文本  sig:和rsa长度一致  rsa:正常rsa
        var verify_string_md5 = Array<UInt8>(SHA_DIGEST_LENGTH, item: 0) //计算的摘要
        md5(input_string, verify_string_md5)// 使用md5 算法计算摘要
        var verify_len_02:Int32 = rsaVerify(NID_md5, verify_string_md5, UInt32(SHA_DIGEST_LENGTH), sign_ret_02, sign_len_02, rsa_02)
        @Expect(verify_len_02, 1) //返回1表示签名验证成功

        // ====== 3 签名: types:NID_md5_sha1 其中m_len:长度必须为36
        // m:正常文本  m_len:签名数据(m)长度  sigret:存放签名后数据 rsa:正常rsa
        var rsa_03 = rsaNew()
        var input_len_03 = input_string.size
        rsaGenerateKey(rsa_03, 512)
        var sign_ret_03: Array<UInt8> = Array<UInt8>(input_len_03*2, item: 0) //存放签名后的数据, 长度一般设置为原数据长度的2倍
        var (sign_flag_03, sign_len_03) = rsaSign(NID_md5_sha1, input_string, 36, sign_ret_03, rsa_03)
        @Expect(sign_flag_03, 1) //返回1表示签名成功

        // ====== 3 签名验证: types:NID_md5_sha1 其中m_len:长度必须为36
        // dgst:正常文本  sig:和rsa长度一致  rsa:正常rsa
        var verify_len_03:Int32 = rsaVerify(NID_md5_sha1, input_string, 36, sign_ret_03, sign_len_03, rsa_03)
        @Expect(verify_len_03, 1) //返回1表示签名验证成功
    }

    // 验证: 签名和验证
    // 验证rsa: 1.未生成公私钥参数的rsa  2.签名和验证使用不同的rsa
    @TestCase
    public func rsa_test_016():Unit{
        input_string = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,23,54,55,56,57,48,78,89,90]
        // 未生成公私钥参数的rsa  签名时coredump
        
        // 签名和验证使用不同的rsa
        var rsa_01 = rsaNew()
        var input_len_01 = input_string.size
        rsaGenerateKey(rsa_01, 512)
        var input_string_sha1 = Array<UInt8>(SHA_DIGEST_LENGTH, item: 0) //计算的摘要
        sha1(input_string, input_string_sha1) // 使用sha1 算法计算摘要
        var sign_ret_01: Array<UInt8> = Array<UInt8>(input_len_01*2, item: 0) //存放签名后的数据, 长度一般设置为原数据长度的2倍
        var (sign_flag_01, sign_len_01) = rsaSign(NID_sha1, input_string_sha1, UInt32(SHA_DIGEST_LENGTH), sign_ret_01, rsa_01)
        @Expect(sign_flag_01, 1) //返回0表示签名失败

        // ====== 1 签名验证: types:NID_sha1 
        // dgst:正常文本  sig:和rsa长度一致  rsa:正常rsa
        var rsa_02 = rsaNew()
        var input_len_02 = input_string.size
        rsaGenerateKey(rsa_02, 512)
        var verify_string_sha1 = Array<UInt8>(SHA_DIGEST_LENGTH, item: 0) //计算的摘要
        sha1(input_string, verify_string_sha1)// 使用sha1 算法计算摘要
        try { //使用rsa_02 进行验证
            var verify_len_01:Int32 = rsaVerify(NID_sha1, verify_string_sha1, UInt32(SHA_DIGEST_LENGTH), sign_ret_01, sign_len_01, rsa_02)
            @Expect(verify_len_01, 1) //返回1表示签名验证成功
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
    }

    // 验证: 签名和验证
    // 验证m和m_len: 1.m和m_len不匹配的情况 2.m为空,m_len为0 
    @TestCase
    public func rsa_test_017():Unit{
        // m 和 m_len 不匹配的情况
        var rsa_01 = rsaNew()
        var input_len_01 = input_string.size
        rsaGenerateKey(rsa_01, 512)
        var sign_ret_01: Array<UInt8> = Array<UInt8>(input_len_01*2, item: 0) //存放签名后的数据, 长度一般设置为原数据长度的2倍
        try { // 使用SHA1 算法的长度值
            var (sign_flag_01, sign_len_01) = rsaSign(NID_md5_sha1, input_string, UInt32(SHA_DIGEST_LENGTH), sign_ret_01, rsa_01)
            @Expect(sign_flag_01, 1) 
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        // m_len为0
        var rsa_02 = rsaNew()
        var input_len_02 = input_string.size
        rsaGenerateKey(rsa_02, 512)
        var sign_ret_02: Array<UInt8> = Array<UInt8>(input_len_02*2, item: 0) 
        try { 
            var (sign_flag_02, sign_len_02) = rsaSign(NID_md5_sha1, input_string, UInt32(0), sign_ret_02, rsa_02)
            @Expect(sign_flag_02, 1) 
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        // m为空 签名时coredump
        var rsa_03 = rsaNew()
        input_string = Array<UInt8>()
        var input_len_03 = input_string.size
        rsaGenerateKey(rsa_03, 512)
        var sign_ret_03: Array<UInt8> = Array<UInt8>(input_len_03*2, item: 0) 
        // var (sign_flag_03, sign_len_03) = rsaSign(NID_md5_sha1, input_string, 36, sign_ret_03, rsa_03)
        // @Expect(sign_flag_03, 1) 
    }

    // 验证: 签名和验证
    // public func rsaSign(types: RsaTypeId, m: Array<UInt8>, m_len: UInt32, sigret: Array<UInt8>, rsa: RSA): (Int32, UInt32) RSA签名
    // public func rsaVerify(types: RsaTypeId, m: Array<UInt8>, m_len: UInt32, sigbuf: Array<UInt8>, siglen: UInt32, rsa: RSA): Int32 RSA签名验证
    // 验证sigret_len: 1.正常签名 验证时sigbuf为空,siglen正常  2.正常签名 验证时sigbuf正常,siglen为错误值  3.正常签名 验证时sigbuf正常,siglen为0
    @TestCase
    public func rsa_test_018():Unit{
        input_string = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,23,54,55,56,57,48,78,89,90]

        // 正常签名 验证时sigbuf为空,siglen正常 签名验证时coredump
        var rsa_01 = rsaNew()
        var input_len_01 = input_string.size
        rsaGenerateKey(rsa_01, 512)
        var sign_ret_01: Array<UInt8> = Array<UInt8>(input_len_01*2, item: 0) //存放签名后的数据, 长度一般设置为原数据长度的2倍
        var (sign_flag_01, sign_len_01) = rsaSign(NID_md5_sha1, input_string, 36, sign_ret_01, rsa_01)
        @Expect(sign_flag_01, 1) 
        var sign_ret_01_other:Array<UInt8> = Array<UInt8>()
        //var verify_len_01:Int32 = rsaVerify(NID_md5_sha1, input_string, 36, sign_ret_01_other, sign_len_01, rsa_01)

        // 正常签名 验证时sigbuf正常,siglen为错误值123
        var rsa_02 = rsaNew()
        var input_len_02 = input_string.size
        rsaGenerateKey(rsa_02, 512)
        var sign_ret_02: Array<UInt8> = Array<UInt8>(input_len_02*2, item: 0) 
        var (sign_flag_02, sign_len_02) = rsaSign(NID_md5_sha1, input_string, 36, sign_ret_02, rsa_02)
        @Expect(sign_flag_02, 1) 
        try { 
            var verify_len_02:Int32 = rsaVerify(NID_md5_sha1, input_string, 36, sign_ret_02, UInt32(sign_len_02 + 2), rsa_02)
            @Expect(verify_len_02, 1) 
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        // 正常签名 验证时sigbuf正常,siglen为0
        var rsa_03 = rsaNew()
        var input_len_03 = input_string.size
        rsaGenerateKey(rsa_03, 512)
        var sign_ret_03: Array<UInt8> = Array<UInt8>(input_len_03*2, item: 0) 
        var (sign_flag_03, sign_len_03) = rsaSign(NID_md5_sha1, input_string, 36, sign_ret_03, rsa_03)
        @Expect(sign_flag_03, 1) 
        try { 
            var verify_len_03:Int32 = rsaVerify(NID_md5_sha1, input_string, 36, sign_ret_03, UInt32(0), rsa_03)
            @Expect(verify_len_03, 1) 
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false   
    }
}