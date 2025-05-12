//3rd_party_lib:crypto-ffi/build/crypto_ffi

import std.unittest.*
import std.unittest.testmacro.*
import crypto_ffi.dsacj.*
import std.fs.*
import std.process.*

/**
 * 验证 签名和签名验证2
 * public func dsaSign(types: DsaTypeId, dgst: Array<UInt8>, sig: Array<UInt8>, dsa: DSA): (Array<UInt8>, UInt32) DSA 签名
 * public func dsaVerify(types: DsaTypeId, dgst: Array<UInt8>, sigbuf: Array<UInt8>, siglen: Int32, dsa: DSA): Int32 DSA 验证
 *
 **/
@Test
public class BigNumTestC {
    var flag = false
    var path: String = Process.current.workingDirectory.toString()
    var input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,23,54,55,56,57,48,78,89,90]

    // 验证: 签名验证时使用不同的dsa 签名类型
    @TestCase
    public func dsa_test_006():Unit{
        // 签名: types:NID_md5  dgst:正常array  sig:和dsa长度一致  dsa:正常dsa
        var dsa_01 = dsaNew()
        dsaGenerateParameters(dsa_01, 512)
        dsaGenerateKey(dsa_01)
        var sign_array_01: SINCALLOC = SINCALLOC(dsa_01)
        var data_01: SINSTR = dsaSign(DsaTypeId.NID_md5, input_string, sign_array_01, dsa_01)
        // 签名验证: types:NID_md5  dgst:正常array  sig:和dsa长度一致  dsa:正常dsa
        var result_01 = dsaVerify(DsaTypeId.NULL, input_string, data_01, dsa_01)
        @Expect(result_01, 1)

        // 签名: types:NID_sha1  dgst:正常array  sig:和dsa长度一致  dsa:正常dsa
        var dsa_02 = dsaNew()
        dsaGenerateParameters(dsa_02, 512)
        dsaGenerateKey(dsa_02)
        var sign_array_02: SINCALLOC = SINCALLOC(dsa_02)
        var data_02: SINSTR = dsaSign(DsaTypeId.NID_sha1, input_string, sign_array_02, dsa_02)
        // 签名验证: types:NID_sha1  dgst:正常array  sig:和dsa长度一致  dsa:正常dsa
        var result_02 = dsaVerify(DsaTypeId.NID_md5, input_string, data_02, dsa_02)
        @Expect(result_02, 1)
    }

    // 验证: 签名数据不一致
    @TestCase
    public func dsa_test_007():Unit{
        var other: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,23,54,55,56,57,48,50,89,90]
        // 签名: types:NID_md5  dgst:正常array  sig:和dsa长度一致  dsa:正常dsa
        var dsa_01 = dsaNew()
        dsaGenerateParameters(dsa_01, 512)
        dsaGenerateKey(dsa_01)
        var sign_array_01: SINCALLOC = SINCALLOC(dsa_01)
        var data_01: SINSTR = dsaSign(DsaTypeId.NID_md5, input_string, sign_array_01, dsa_01)
        // 签名验证: types:NID_md5  dgst:正常array  sig:和dsa长度一致  dsa:正常dsa
        var result_01 = dsaVerify(DsaTypeId.NID_md5, other, data_01, dsa_01)
        @Expect(result_01, 1)
    }

    // 验证: dsa 不一致 dsa为空
    @TestCase
    public func dsa_test_008():Unit{

        // 签名: types:NID_sha256  dgst:正常array   dsa:正常dsa
        var dsa_03 = dsaNew()
        dsaGenerateParameters(dsa_03, 512)
        dsaGenerateKey(dsa_03)
        var dsa_03_3 = dsaNew()
        dsaGenerateParameters(dsa_03_3, 1024)
        dsaGenerateKey(dsa_03_3)
        var sign_array_03: SINCALLOC = SINCALLOC(dsa_03)
        var data_03: SINSTR = dsaSign(DsaTypeId.NID_sha256, input_string, sign_array_03, dsa_03)
        // 签名验证: types:NID_sha256  dgst:正常array    dsa:其他dsa
        try {
            var result_03 = dsaVerify(DsaTypeId.NID_sha256, input_string, data_03, dsa_03_3)
            @Expect(result_03, 1)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false  
        

        // 签名: types:NID_sha384  dgst:正常array  dsa:正常dsa
        var dsa_04 = dsaNew()
        dsaGenerateParameters(dsa_04, 512)
        dsaGenerateKey(dsa_04)
        var dsa_04_4 = dsaNew()
        var sign_array_04: SINCALLOC = SINCALLOC(dsa_04)
        var data_04: SINSTR = dsaSign(DsaTypeId.NID_sha384, input_string, sign_array_04, dsa_04)
        // 签名验证: types:NID_sha384  dgst:正常array  dsa:空dsa
        try {
            var result_04 = dsaVerify(DsaTypeId.NID_sha384, input_string, data_04, dsa_04_4)
            @Expect(result_04, 1)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false   
    }
}