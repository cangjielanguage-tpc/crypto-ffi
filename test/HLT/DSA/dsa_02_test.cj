//3rd_party_lib:cryptocj/build/cryptocj
//data_file:dsa_02_test.txt
//data_file:dsa_03_test.txt

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import dsacj.*
from std import fs.*
from std import os.posix.*

/**
 * 验证 签名和签名验证1
 * public func dsaSign(types: DsaTypeId, dgst: Array<UInt8>, sig: Array<UInt8>, dsa: DSA): (Array<UInt8>, UInt32) DSA 签名
 * public func dsaVerify(types: DsaTypeId, dgst: Array<UInt8>, sigbuf: Array<UInt8>, siglen: Int32, dsa: DSA): Int32 DSA 验证
 *
 **/
@Test
public class DSATestB {
    var flag = false
    var path: String = getcwd()
    var input_string: Array<UInt8> = Array<UInt8>()
    // 验证: dsa 签名类型
    @TestCase
    public func dsa_test_003():Unit{
        let pathName: String = "${path}/dsa_02_test.txt"
        var fileData: File = File(pathName, Open(true, true))
        if (fileData.canRead()) {
            input_string = fileData.readToEnd()
            fileData.close()   
        } else {
            println("open fail")
        }

        // 签名类型: NID_md5 | NID_sha1 | NID_sha256 | NID_sha384 | NID_sha512 | NID_md5_sha1 | NULL
        // 签名: types:NID_md5  dgst:正常文本  sig:和dsa长度一致  dsa:正常dsa
        var dsa_01 = dsaNew()
        dsaGenerateParameters(dsa_01, 512)
        dsaGenerateKey(dsa_01)
        var sign_array_01: SINCALLOC = SINCALLOC(dsa_01)
        var data_01: SINSTR = dsaSign(DsaTypeId.NID_md5, input_string, sign_array_01, dsa_01)
        // 签名验证: types:NID_md5  dgst:正常文本  sig:和dsa长度一致  dsa:正常dsa
        var result_01 = dsaVerify(DsaTypeId.NID_md5, input_string, data_01, dsa_01)
        @Expect(result_01, 1)

        // 签名: types:NID_sha1  dgst:正常文本  sig:和dsa长度一致  dsa:正常dsa
        var dsa_02 = dsaNew()
        dsaGenerateParameters(dsa_02, 512)
        dsaGenerateKey(dsa_02)
        var sign_array_02: SINCALLOC = SINCALLOC(dsa_02)
        var data_02: SINSTR = dsaSign(DsaTypeId.NID_sha1, input_string, sign_array_02, dsa_02)
        // 签名验证: types:NID_sha1  dgst:正常文本  sig:和dsa长度一致  dsa:正常dsa
        var result_02 = dsaVerify(DsaTypeId.NID_sha1, input_string, data_02, dsa_02)
        @Expect(result_02, 1)

        // 签名: types:NID_sha256  dgst:正常文本  sig:和dsa长度一致  dsa:正常dsa
        var dsa_03 = dsaNew()
        dsaGenerateParameters(dsa_03, 512)
        dsaGenerateKey(dsa_03)
        var sign_array_03: SINCALLOC = SINCALLOC(dsa_03)
        var data_03: SINSTR = dsaSign(DsaTypeId.NID_sha256, input_string, sign_array_03, dsa_03)
        // 签名验证: types:NID_sha256  dgst:正常文本  sig:和dsa长度一致  dsa:正常dsa
        var result_03 = dsaVerify(DsaTypeId.NID_sha256, input_string, data_03, dsa_03)
        @Expect(result_03, 1)

        // 签名: types:NID_sha384  dgst:正常文本  sig:和dsa长度一致  dsa:正常dsa
        var dsa_04 = dsaNew()
        dsaGenerateParameters(dsa_04, 512)
        dsaGenerateKey(dsa_04)
        var sign_array_04: SINCALLOC = SINCALLOC(dsa_04)
        var data_04: SINSTR = dsaSign(DsaTypeId.NID_sha384, input_string, sign_array_04, dsa_04)
        // 签名验证: types:NID_sha384  dgst:正常文本  sig:和dsa长度一致  dsa:正常dsa
        var result_04 = dsaVerify(DsaTypeId.NID_sha384, input_string, data_04, dsa_04)
        @Expect(result_04, 1)

        // 签名: types:NID_sha512  dgst:正常文本  sig:和dsa长度一致  dsa:正常dsa
        var dsa_05 = dsaNew()
        dsaGenerateParameters(dsa_05, 512)
        dsaGenerateKey(dsa_05)
        var sign_array_05: SINCALLOC = SINCALLOC(dsa_05)
        var data_05: SINSTR = dsaSign(DsaTypeId.NID_sha512, input_string, sign_array_05, dsa_05)
        // 签名验证: types:NID_sha512  dgst:正常文本  sig:和dsa长度一致  dsa:正常dsa
        var result_05 = dsaVerify(DsaTypeId.NID_sha512, input_string, data_05, dsa_05)
        @Expect(result_05, 1)

        // 签名: types:NID_md5_sha1  dgst:正常文本  sig:和dsa长度一致  dsa:正常dsa
        var dsa_06 = dsaNew()
        dsaGenerateParameters(dsa_06, 512)
        dsaGenerateKey(dsa_06)
        var sign_array_06: SINCALLOC = SINCALLOC(dsa_06)
        var data_06: SINSTR = dsaSign(DsaTypeId.NID_md5_sha1, input_string, sign_array_06, dsa_06)
        // 签名验证: types:NID_md5_sha1  dgst:正常文本  sig:和dsa长度一致  dsa:正常dsa
        var result_06 = dsaVerify(DsaTypeId.NID_md5_sha1, input_string, data_06, dsa_06)
        @Expect(result_06, 1)

        // 签名: types:NULL  dgst:正常文本  sig:和dsa长度一致  dsa:正常dsa
        var dsa_07 = dsaNew()
        dsaGenerateParameters(dsa_07, 512)
        dsaGenerateKey(dsa_07)
        var sign_array_07: SINCALLOC = SINCALLOC(dsa_07)
        var data_07: SINSTR = dsaSign(DsaTypeId.NULL, input_string, sign_array_07, dsa_07)
        // 签名验证: types:NULL  dgst:正常文本  sig:和dsa长度一致  dsa:正常dsa
        var result_07 = dsaVerify(DsaTypeId.NULL, input_string, data_07, dsa_07)
        @Expect(result_07, 1)
    }

    // 验证: 签名数据为array和非正常数据
    @TestCase
    public func dsa_test_004():Unit{
        let pathName: String = "${path}/dsa_03_test.txt"
        var fileData: File = File(pathName, Open(true, true))
        if (fileData.canRead()) {
            input_string = fileData.readToEnd()
            fileData.close()   
        } else {
            println("open fail")
        }

        // 签名: types:NID_md5  dgst:空文本  sig:和dsa长度一致  dsa:正常dsa
        var dsa_01 = dsaNew()
        dsaGenerateParameters(dsa_01, 512)
        dsaGenerateKey(dsa_01)
        var sign_array_01: SINCALLOC = SINCALLOC(dsa_01)
        try {
            var data_01: SINSTR = dsaSign(DsaTypeId.NID_md5, input_string, sign_array_01, dsa_01)
            // 签名验证: types:NID_md5  dgst:空文本  sig:和dsa长度一致  dsa:正常dsa
            var result_01 = dsaVerify(DsaTypeId.NID_md5, input_string, data_01, dsa_01)
            @Expect(result_01, 1)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        // 签名: types:NID_sha1  dgst:正常array  sig:和dsa长度一致  dsa:正常dsa
        input_string = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,23,54,55,56,57,48,78,89,90]
        var dsa_02 = dsaNew()
        dsaGenerateParameters(dsa_02, 512)
        dsaGenerateKey(dsa_02)
        var sign_array_02: SINCALLOC = SINCALLOC(dsa_02)
        var data_02: SINSTR = dsaSign(DsaTypeId.NID_sha1, input_string, sign_array_02, dsa_02)
        // 签名验证: types:NID_sha1  dgst:正常array  sig:和dsa长度一致  dsa:正常dsa
        var result_02 = dsaVerify(DsaTypeId.NID_sha1, input_string, data_02, dsa_02)
        @Expect(result_02, 1)

        // 签名: types:NID_sha256  dgst:空Array  sig:和dsa长度一致  dsa:正常dsa
        input_string = []
        var dsa_03 = dsaNew()
        dsaGenerateParameters(dsa_03, 512)
        dsaGenerateKey(dsa_03)
        var sign_array_03:SINCALLOC = SINCALLOC(dsa_03)
        try {
            var data_03: SINSTR = dsaSign(DsaTypeId.NID_sha256, input_string, sign_array_03, dsa_03)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false 
    }

    // 验证: 空dsa
    @TestCase
    public func dsa_test_005():Unit{
        input_string = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,23,54,55,56,57,48,78,89,90]
        // 签名: types:NID_sha1  dgst:正常array  sig:和dsa长度一致  dsa:空dsa
        var dsa_01 = dsaNew()
        /* 0.35.6版本 sign_array_01使用空dsa创建时会coredump
        var sign_array_01:SINCALLOC = SINCALLOC(dsa_01)
        try {
            var data_01: SINSTR = dsaSign(DsaTypeId.NID_md5, input_string, sign_array_01, dsa_01)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false 
        */
    }
}