//3rd_party_lib:cryptocj/build/cryptocj
//data_file:dh_test_006_01.pem
//data_file:dh_test_006_02.pem
//data_file:dh_test_006_03.pem
//data_file:dh_test_008_01.txt
//data_file:dh_test_008_02.txt
//data_file:dh_test_008_03.txt

from std import unittest.*
from std import unittest.testmacro.*

from cryptocj import dhcj.*
from cryptocj import bignumcj.*
from encoding import base64.*
from cryptocj import utils.*
from std import fs.*
from std import os.posix.*

/**
 * 验证 密钥文件读写
 * public func pemWriteDHparams(params_fn: String, x: DH): Unit 将密钥参数输出到 pem 文件
 * public func pemReadDHparams(params_fn: String, x: UInt64): DH 从文件读取密钥参数
 * 
 **/
@Test
public class DHTestB {
    var flag = false
    var path: String = getcwd()

    // 验证: public func pemWriteDHparams(params_fn: String, x: DH): Unit 将密钥参数输出到 pem 文件
    // 验证: public func pemReadDHparams(params_fn: String, x: UInt64): DH 从文件读取密钥参数
    // 验证DH: 1.空DH   2.设置了参数没有设置密钥的DH 3.设置了参数和密钥的DH
    // 验证文件路径 1.正常路径
    @TestCase
    public func dh_test_006():Unit{
        var path_para_01 = "${path}/dh_test_006_01.pem"
        var path_para_02 = "${path}/dh_test_006_02.pem"
        var path_para_03 = "${path}/dh_test_006_03.pem"

        var dh_01: DH = dhNew()
        var dh_read_01: DH = dhNew()
        var pub_key_01: CPointer<BIGNUM> = CPointer<BIGNUM>()
        var pub_key_read_01: CPointer<BIGNUM> = CPointer<BIGNUM>()       
        try {
            pemWriteDHparams(path_para_01, dh_01) 
        } catch (ex: Exception) {
            println(ex)
        }

        var dh_02: DH = dhNew()
        var dh_read_02: DH = dhNew()
        var pub_key_02: CPointer<BIGNUM> = CPointer<BIGNUM>()
        var pub_key_read_02: CPointer<BIGNUM> = CPointer<BIGNUM>()
        dhGenerateParameters(dh_02, 513, DH_GENERATOR_2)
        pub_key_02 = dhGetPubKey(dh_02)
        pemWriteDHparams(path_para_02, dh_02)
        dh_read_02 = pemReadDHparams(path_para_02)
        pub_key_read_02 = dhGetPubKey(dh_read_02)

        @Expect(bnCmp(pub_key_read_02, pub_key_02) == 0) // 公钥都为空

        var dh_03:DH = dhNew()
        var dh_read_03: DH = dhNew()
        var pub_key_03: CPointer<BIGNUM> = bnNew()
        var pub_key_read_03: CPointer<BIGNUM> = bnNew()
        dhGenerateParameters(dh_03, 888, DH_GENERATOR_5)
        dhGenerateKey(dh_03) 
        pub_key_03 = dhGetPubKey(dh_03)
        pemWriteDHparams(path_para_03, dh_03)
        dh_read_03 = pemReadDHparams(path_para_03)
        dhCheck(dh_read_03)
        dhGenerateKey(dh_read_03) 
        pub_key_read_03 = dhGetPubKey(dh_read_03)
        @Expect(bnCmp(pub_key_03, pub_key_read_03) != 0) // 读取参数后生成公钥, 和之前时不同的
    }
    
    // 验证: public func pemWriteDHparams(params_fn: String, x: DH): Unit 将密钥参数输出到 pem 文件
    // 验证: public func pemReadDHparams(params_fn: String, x: UInt64): DH 从文件读取密钥参数
    // 验证DH: 1.空DH   2.正常DH
    // 验证文件路径 空路径
    @TestCase
    public func dh_test_007():Unit{
        var path_null = ""
        var dh_01: DH = dhNew()
        var dh_read_01: DH = dhNew()
        try {
            pemWriteDHparams(path_null, dh_01)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false
        try {
            dh_read_01 = pemReadDHparams(path_null)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        var dh_02: DH = dhNew()
        var dh_read_02: DH = dhNew()
        dhGenerateParameters(dh_02, 513, DH_GENERATOR_2)
        try {
            pemWriteDHparams(path_null, dh_02)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false
        try {
            dh_read_02 = pemReadDHparams(path_null)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        var dh_03:DH = dhNew()
        var dh_read_03: DH = dhNew()
        dhGenerateParameters(dh_03, 888, DH_GENERATOR_5)
        dhGenerateKey(dh_03)
        try {
            pemWriteDHparams(path_null, dh_03)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false
        try {
            dh_read_03 = pemReadDHparams(path_null)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false
    }

    // 验证: public func pemWriteDHparams(params_fn: String, x: DH): Unit 将密钥参数输出到 pem 文件
    // 验证: public func pemReadDHparams(params_fn: String, x: UInt64): DH 从文件读取密钥参数
    // 验证DH: 1.空DH   2.正常DH
    // 验证文件路径 非.pem后缀文件路径
    @TestCase
    public func dh_test_008():Unit{
        var path_other_01 = "${path}/dh_test_008_01.txt"
        var path_other_02 = "${path}/dh_test_008_02.txt"
        var path_other_03 = "${path}/dh_test_008_03.txt"
        var dh_01: DH = dhNew()
        var dh_read_01: DH = dhNew()
        try {
            pemWriteDHparams(path_other_01, dh_01)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false
        try {
            dh_read_01 = pemReadDHparams(path_other_01)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false
        var dh_02: DH = dhNew()
        var dh_read_02: DH = dhNew()
        dhGenerateParameters(dh_02, 513, DH_GENERATOR_2)
        try {
            pemWriteDHparams(path_other_02, dh_02)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false
        try {
            dh_read_02 = pemReadDHparams(path_other_02)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        var dh_03:DH = dhNew()
        var dh_read_03: DH = dhNew()
        dhGenerateParameters(dh_03, 888, DH_GENERATOR_5)
        dhGenerateKey(dh_03)
        try {
            pemWriteDHparams(path_other_03, dh_03)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false
        try {
            dh_read_03 = pemReadDHparams(path_other_03)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false
    }
}