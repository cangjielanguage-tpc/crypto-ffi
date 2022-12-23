//3rd_party_lib:cryptocj/build/cryptocj
//data_file:ecc_test_pub.pem
//data_file:ecc_test_pri.pem

from std import unittest.*
from std import unittest.testmacro.*
from std import os.posix.*
from cryptocj import eccj.*
from encoding import hex.*
from std import fs.*
from cryptocj import utils.*
from cryptocj import bignumcj.*

/**
 * 验证 签名和验证 从文件中读取公私钥
 * public func ecdsaSign(dgst: Array<UInt8>, sig: SIN_MALLOC, eckey: EC_KEY): SINSTR  使用提供的私钥进行签名
 * public func ecdsaVerify(dgst: Array<UInt8>, sig: SINSTR, eckey: EC_KEY): Int32  使用指定的公钥验证签名
 *
 **/
@Test
public class ECCTestD {
    var flag = false
    var path: String = getcwd()
    var input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,23,54,55,56,57,48,78,89,90]
    var path_pub = "${path}/ecc_test_pub.pem"
    var path_pri = "${path}/ecc_test_pri.pem"

    // 验证: 签名使用文件中读取的私钥
    @TestCase
    public func ecc_test_010():Unit{
        var ecc_key = writeKey()
        var key_size = ecdsaSize(ecc_key)
        var sign_buffer:SIN_MALLOC = SIN_MALLOC(key_size)
        var read_ecc_key = pemReadEcPri(path_pri)
        // 签名
        var sign_result:SINSTR = ecdsaSign(input_string, sign_buffer, read_ecc_key)
        // 签名验证
        var verify_result:Int32 = ecdsaVerify(input_string, sign_result, ecc_key) 
        ecKeyFree(ecc_key)
        ecKeyFree(read_ecc_key)
        if (verify_result == 1) {
            @Expect(true)
        } else {
            @Expect(false) 
        }
    }

    // 验证: 验证使用文件中读取的公钥
    @TestCase
    public func ecc_test_011():Unit{
        var ecc_key = writeKey()
        var key_size = ecdsaSize(ecc_key)
        var sign_buffer:SIN_MALLOC = SIN_MALLOC(key_size)
        // 签名
        var sign_result:SINSTR = ecdsaSign(input_string, sign_buffer, ecc_key)
        // 签名验证
        var read_ecc_key = pemReadEcPub(path_pub)
        var verify_result:Int32 = ecdsaVerify(input_string, sign_result, read_ecc_key)
        ecKeyFree(ecc_key)
        ecKeyFree(read_ecc_key)
        if (verify_result == 1) {
            @Expect(true)
        } else {
            @Expect(false) 
        }    
    }

    // 验证: 签名和验证都使用文件中读取, 验证公私钥互换使用的情况
    @TestCase
    public func ecc_test_012():Unit{
        var ecc_key = writeKey()
        var key_size = ecdsaSize(ecc_key)
        var sign_buffer:SIN_MALLOC = SIN_MALLOC(key_size)
        var read_ecc_key_pub = pemReadEcPub(path_pub)
        var read_ecc_key_pri = pemReadEcPri(path_pri)
        try {
            // 公钥签名
            var sign_result_pub:SINSTR = ecdsaSign(input_string, sign_buffer, read_ecc_key_pub)
            // 私钥签名验证
            var verify_result_pri:Int32 = ecdsaVerify(input_string, sign_result_pub, read_ecc_key_pri)
        }catch(ex: CryptoException) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
        // 签名
        var sign_result:SINSTR = ecdsaSign(input_string, sign_buffer, read_ecc_key_pri)
        // 签名验证
        var verify_result:Int32 = ecdsaVerify(input_string, sign_result, read_ecc_key_pub)
        ecKeyFree(ecc_key)
        ecKeyFree(read_ecc_key_pub)
        ecKeyFree(read_ecc_key_pri)
        if (verify_result == 1) {
            @Expect(true)
        } else {
            @Expect(false) 
        }     
    }
    
    // 生成公私钥写到文件中
    func writeKey(): EC_KEY {
        var ecc_key:EC_KEY = ecKeyNew()
        var ecc_group:EC_GROUP = ecGroup()
        ecc_group = ecGroupNewByCurveName(NID_wap_wsg_idm_ecid_wtls4)
        ecKeySetGroup(ecc_key, ecc_group)
        ecKeyGenerateKey(ecc_key)
        ecKeyCheckKey(ecc_key)
        var key_size = ecdsaSize(ecc_key)
        var ecc_pub:EC_POINT = ecKeyGet0PublicKey(ecc_key)
        var ecc_pri:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_key)
        pemWriteEcPub(path_pub, ecc_key)
        pemWriteEcPri(path_pri, ecc_key)
        return ecc_key
    }
}