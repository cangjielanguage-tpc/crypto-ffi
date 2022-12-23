//3rd_party_lib:cryptocj/build/cryptocj
//data_file:rsa_test_019_pri.pem
//data_file:rsa_test_019_pub.pem
//data_file:rsa_test_020_pri.pem
//data_file:rsa_test_020_pub.pem
//data_file:rsa_test_020_other_pri.pem
//data_file:rsa_test_020_other_pub.pem
//data_file:rsa_test_021_pri.pem
//data_file:rsa_test_021_pub.pem

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import rsacj.*
from std import fs.*
from std import os.posix.*
from cryptocj import sha1cj.*
from cryptocj import md5cj.*

/**
 * 验证 从文件中读取密钥进行签名和验证
 * public func rsaSign(types: RsaTypeId, m: Array<UInt8>, m_len: UInt32, sigret: Array<UInt8>, rsa: RSA): (Int32, UInt32) RSA签名
 * public func rsaVerify(types: RsaTypeId, m: Array<UInt8>, m_len: UInt32, sigbuf: Array<UInt8>, siglen: UInt32, rsa: RSA): Int32 RSA签名验证
 **/
@Test
public class RSATestE {
    var flag = false
    var path: String = getcwd()
    var input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,23,54,55,56,57,48,78,89,90]

    var path_01_pri = "${path}/rsa_test_019_pri.pem"
    var path_01_pub = "${path}/rsa_test_019_pub.pem"
    var path_02_pri = "${path}/rsa_test_020_pri.pem"
    var path_02_pub = "${path}/rsa_test_020_pub.pem"
    var path_other_pri = "${path}/rsa_test_020_other_pri.pem"
    var path_other_pub = "${path}/rsa_test_020_other_pub.pem"
    var path_03_pri = "${path}/rsa_test_021_pri.pem"
    var path_03_pub = "${path}/rsa_test_021_pub.pem"

    // 验证: 签名和验证都使用文件中读取的正确的密钥
    @TestCase
    public func rsa_test_019():Unit{
        // 先写入密钥到文件中
        var rsa_01 = rsaNew()
        rsaGenerateKey(rsa_01, 512)
        @Expect(rsaCheckKey(rsa_01), 1)
        pemWriteRsaPri(path_01_pri, rsa_01, false)
        pemWriteRsaPub(path_01_pub, rsa_01, false, 1)

        var sign_01 = Array<UInt8>(input_string.size * 2, item: 0)
        var (sign_flag_01, sign_len_01)  = rsaPriSign(path_01_pri, input_string, sign_01, NID_sha1)
        @Expect(sign_flag_01)
        var verify_ret_01 = rsaPubVerify(path_01_pub, input_string, sign_01, sign_len_01, NID_sha1)
        @Expect(verify_ret_01)

        var sign_02 = Array<UInt8>(input_string.size * 2, item: 0)
        var (sign_flag_02, sign_len_02)  = rsaPriSign(path_01_pri, input_string, sign_02, NID_md5)
        @Expect(sign_flag_02)
        var verify_ret_02 = rsaPubVerify(path_01_pub, input_string, sign_02, sign_len_02, NID_md5)
        @Expect(verify_ret_02)

        var sign_03 = Array<UInt8>(input_string.size * 2, item: 0)
        var (sign_flag_03, sign_len_03)  = rsaPriSign(path_01_pri, input_string, sign_03, NID_md5_sha1)
        @Expect(sign_flag_03)
        var verify_ret_03 = rsaPubVerify(path_01_pub, input_string, sign_03, sign_len_03, NID_md5_sha1)
        @Expect(verify_ret_03)
    }

    // 验证: 签名和验证都使用文件中读取的, 但不是配对的密钥
    @TestCase
    public func rsa_test_020():Unit{
        // 先写入密钥到文件中
        var rsa_01 = rsaNew()
        rsaGenerateKey(rsa_01, 512)
        @Expect(rsaCheckKey(rsa_01), 1)
        pemWriteRsaPri(path_02_pri, rsa_01, true)
        pemWriteRsaPub(path_02_pub, rsa_01, true, 1)

        var rsa_01_other = rsaNew()
        rsaGenerateKey(rsa_01_other, 512)
        @Expect(rsaCheckKey(rsa_01_other), 1)
        pemWriteRsaPri(path_other_pri, rsa_01_other, true)
        pemWriteRsaPub(path_other_pub, rsa_01_other, true, 1)

        var sign_01 = Array<UInt8>(input_string.size * 2, item: 0)
        var (sign_flag_01, sign_len_01)  = rsaPriSign(path_02_pri, input_string, sign_01, NID_sha1)
        @Expect(sign_flag_01)
        var verify_ret_01 = rsaPubVerify(path_other_pub, input_string, sign_01, sign_len_01, NID_sha1)
        @Expect(verify_ret_01, false)

        var sign_02 = Array<UInt8>(input_string.size * 2, item: 0)
        var (sign_flag_02, sign_len_02)  = rsaPriSign(path_02_pri, input_string, sign_02, NID_md5)
        @Expect(sign_flag_02)
        var verify_ret_02 = rsaPubVerify(path_other_pub, input_string, sign_02, sign_len_02, NID_md5)
        @Expect(verify_ret_02, false)

        var sign_03 = Array<UInt8>(input_string.size * 2, item: 0)
        var (sign_flag_03, sign_len_03)  = rsaPriSign(path_other_pri, input_string, sign_03, NID_md5_sha1)
        @Expect(sign_flag_03)
        var verify_ret_03 = rsaPubVerify(path_02_pub, input_string, sign_03, sign_len_03, NID_md5_sha1)
        @Expect(verify_ret_03, false)
    }

    // 验证: 签名使用文件中读取的密钥  验证使用文件中读取的密钥
    @TestCase
    public func rsa_test_021():Unit{
        // 先写入密钥到文件中
        var rsa_01 = rsaNew()
        rsaGenerateKey(rsa_01, 512)
        @Expect(rsaCheckKey(rsa_01), 1)
        pemWriteRsaPri(path_03_pri, rsa_01, true)
        pemWriteRsaPub(path_03_pub, rsa_01, true, 1)

        // 签名使用文件中读取的密钥
        var sign_01 = Array<UInt8>(input_string.size * 2, item: 0)
        var (sign_flag_01, sign_len_01)  = rsaPriSign(path_03_pri, input_string, sign_01, NID_sha1)
        @Expect(sign_flag_01)
        var uchash_01 = Array<UInt8>(SHA_DIGEST_LENGTH, item: 0) 
        sha1(input_string, uchash_01) //计算摘要
        var verify_ret_01 = rsaVerify(NID_sha1, uchash_01, UInt32(SHA_DIGEST_LENGTH), sign_01, UInt32(sign_len_01), rsa_01) 
        @Expect(verify_ret_01,1)

        // 验证使用文件中读取的密钥
        var sign_02 = Array<UInt8>(input_string.size * 2, item: 0)
        var uchash_02 = Array<UInt8>(MD5_DIGEST_LENGTH, item: 0) //计算的摘要
        md5(input_string, uchash_02)
        var (sign_flag_02, sign_len_02) = rsaSign(NID_md5, uchash_02, UInt32(MD5_DIGEST_LENGTH), sign_02, rsa_01)
        @Expect(sign_flag_02, 1)
        var verify_ret_02 = rsaPubVerify(path_03_pub, input_string, sign_02, Int32(sign_len_02), NID_md5)
        @Expect(verify_ret_02)
    }

    // 私钥签名  filename 证书路径  src 待签名源数据  sign 签名存放
    func rsaPriSign(filename: String, src: Array<UInt8>, sign: Array<UInt8>, types: RsaTypeId): (Bool, Int32) {
        if (types.id() == NID_sha1.id()) {
            var uchash = Array<UInt8>(SHA_DIGEST_LENGTH, item: 0) //计算的摘要
            sha1(src, uchash)
            var rsa: RSA = pemReadRsaPri(filename, false)
            let (ret, signlen) = rsaSign(NID_sha1, uchash, UInt32(SHA_DIGEST_LENGTH), sign, rsa)
            if (ret == -1) {
                println("rsaSign error!")
                rsaFree(rsa)
                return (false, Int32(0))
            }
            rsaFree(rsa)
            return (true, Int32(signlen))
        } else if (types.id() == NID_md5.id()) {
            var uchash = Array<UInt8>(MD5_DIGEST_LENGTH, item: 0) //计算的摘要
            md5(src, uchash)
            var rsa: RSA = pemReadRsaPri(filename, false)
            let (ret, signlen) = rsaSign(NID_md5, uchash, UInt32(MD5_DIGEST_LENGTH), sign, rsa)
            if (ret == -1) {
                println("rsaSign error!")
                rsaFree(rsa)
                return (false, Int32(0))
            }
            rsaFree(rsa)
            return (true, Int32(signlen))
        } else if (types.id() == NID_md5_sha1.id()) {
            var uchash = Array<UInt8>(36, item: 0) 
            var rsa: RSA = pemReadRsaPri(filename, false)
            let (ret, signlen) = rsaSign(NID_md5_sha1, uchash, UInt32(36), sign, rsa)
            if (ret == -1) {
                println("rsaSign error!")
                rsaFree(rsa)
                return (false, Int32(0))
            }
            rsaFree(rsa)
            return (true, Int32(signlen))
        } else {
            return (false, Int32(0))
        }
    }

    // 公钥签名验证 filename 证书路径 src 待验签源数据  sign 签名后的数据  signlen 签名长度
    func rsaPubVerify(filename: String, src: Array<UInt8>, sign: Array<UInt8>, signlen: Int32, types: RsaTypeId): Bool {
        if (types.id() == NID_sha1.id()) {
            var uchash = Array<UInt8>(SHA_DIGEST_LENGTH, item: 0) //计算的摘要
            sha1(src, uchash)
            var rsa: RSA = pemReadRsaPub(filename, false, 1)
            try { 
                let ret = rsaVerify(NID_sha1, uchash, UInt32(SHA_DIGEST_LENGTH), sign, UInt32(signlen), rsa)
                if (ret != 1) {
                    println("rsaVerify error!")
                    rsaFree(rsa)
                    return false
                }
                rsaFree(rsa) // 释放内存
                return true 
            } catch (ex: Exception) {
                println(ex)
                rsaFree(rsa) // 释放内存
                return false
            } 
        } else if (types.id() == NID_md5.id()) {
            var uchash = Array<UInt8>(MD5_DIGEST_LENGTH, item: 0) //计算的摘要
            md5(src, uchash)
            var rsa: RSA = pemReadRsaPub(filename, false, 1)
            try { 
                let ret = rsaVerify(NID_md5, uchash, UInt32(MD5_DIGEST_LENGTH), sign, UInt32(signlen), rsa)
                if (ret != 1) {
                    println("rsaVerify error!")
                    rsaFree(rsa)
                    return false
                }
                rsaFree(rsa) // 释放内存
                return true 
            } catch (ex: Exception) {
                println(ex)
                rsaFree(rsa) // 释放内存
                return false
            } 
        } else if (types.id() == NID_md5_sha1.id()) {
            var uchash = Array<UInt8>(36, item: 0) 
            var rsa: RSA = pemReadRsaPub(filename, false, 1)
            try { 
                let ret = rsaVerify(NID_md5_sha1, uchash, UInt32(36), sign, UInt32(signlen), rsa)
                if (ret != 1) {
                    println("rsaVerify error!")
                    rsaFree(rsa)
                    return false
                }
                rsaFree(rsa) // 释放内存
                return true 
            } catch (ex: Exception) {
                println(ex)
                rsaFree(rsa) // 释放内存
                return false
            } 
        } else {
            return false
        }
    }
}