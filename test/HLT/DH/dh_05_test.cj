//3rd_party_lib:crypto-ffi/build/crypto_ffi
//data_file:dh_test_017_01.pem
//data_file:dh_test_017_02.pem

import std.unittest.*
import std.unittest.testmacro.*
import crypto_ffi.dhcj.*
import crypto_ffi.bignumcj.*
import stdx.encoding.base64.*
import crypto_ffi.utils.*
import std.fs.*
import std.process.*

/**
 * 验证 从文件中读取的密钥做计算,验证准确性
 * 
 **/
@Test
public class DHTestE {
    var flag = false
    var path: String = Process.current.workingDirectory.toString()
    var path_para_01 = "${path}/dh_test_017_01.pem"
    var path_para_02 = "${path}/dh_test_017_02.pem"
    

    // 验证: personA从文件中读取  personB自动生成
    @TestCase
    public func dh_test_017():Unit{
        var dh_A: DH = dhNew()
        dhGenerateParameters(dh_A, 888, DH_GENERATOR_5)
        dhGenerateKey(dh_A) 
        var p: CPointer<BIGNUM> = dhGetP(dh_A)
        var g: CPointer<BIGNUM> = dhGetG(dh_A)
        var pub_key_A: CPointer<BIGNUM> = CPointer<BIGNUM>()
        pub_key_A = dhGetPubKey(dh_A)
        dhCheckPubKey(dh_A, pub_key_A) // 检测公钥
        pemWriteDHparams(path_para_01, dh_A) //将 dh_A 的密钥写入文件

        var q_B: CPointer<BIGNUM> = CPointer<BIGNUM>()
        var dh_B: DH = dhNew()
        dnSetPQG(dh_B, p, q_B, g) 
        dhGenerateKey(dh_B)
        var pub_key_B: CPointer<BIGNUM> = CPointer<BIGNUM>()
        pub_key_B = dhGetPubKey(dh_B)
        dhCheckPubKey(dh_B, pub_key_B) // 检测公钥
        pemWriteDHparams(path_para_02, dh_B) //将 dh_B 的密钥写入文件

        var dh_read_A: DH = dhNew()
        dh_read_A = pemReadDHparams(path_para_01) // 从文件中读取密钥
        dhCheck(dh_read_A)
        dhGenerateKey(dh_read_A) //生成密钥
        var pub_key_read_A: CPointer<BIGNUM> = CPointer<BIGNUM>()
        pub_key_read_A = dhGetPubKey(dh_read_A) // 获取公钥
        dhCheckPubKey(dh_read_A, pub_key_read_A) // 检测公钥

        var dh_read_B: DH = dhNew()
        dh_read_B = pemReadDHparams(path_para_02) // 从文件中读取密钥
        dhCheck(dh_read_B)
        dhGenerateKey(dh_read_B) //生成密钥
        var pub_key_read_B: CPointer<BIGNUM> = CPointer<BIGNUM>()
        pub_key_read_B = dhGetPubKey(dh_read_B) // 获取公钥
        dhCheckPubKey(dh_read_B, pub_key_read_B) // 检测公钥

        var key_A: SHAREMALLOC = SHAREMALLOC(dh_read_A)
        var key_B: SHAREMALLOC = SHAREMALLOC(dh_read_B)

        var (len1, sharekey_A) = dhComputeKey(key_A, pub_key_read_B, dh_read_A)
        var (len2, sharekey_B) = dhComputeKey(key_B, pub_key_read_A, dh_read_B)
        println(len1)
        println(len2)
        //@Expect((sharekey_A == sharekey_B), false)
        @Expect(sharekey_A, sharekey_B)
        
        var key_C: SHAREMALLOC = SHAREMALLOC(dh_A)
        var key_D: SHAREMALLOC = SHAREMALLOC(dh_B)

        var (len3, sharekey_C) = dhComputeKey(key_C, pub_key_B, dh_A)
        var (len4, sharekey_D) = dhComputeKey(key_D, pub_key_A, dh_B)
        println(len3)
        println(len4)
        //@Expect((sharekey_C == sharekey_D), false)
        @Expect(sharekey_C, sharekey_D)
    }
}