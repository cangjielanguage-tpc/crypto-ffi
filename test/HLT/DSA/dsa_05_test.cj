//3rd_party_lib:crypto4cj/build/crypto4cj
//data_file:dsa_02_test.txt
//data_file:dsa_03_test.txt
//data_file:dsa_test_012_pri.pem
//data_file:dsa_test_012_pub.pem
//data_file:dsa_test_012_other_pri.pem
//data_file:dsa_test_012_other_pub.pem
//data_file:dsa_test_012.txt

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import dsacj.*
from std import fs.*
from std import os.posix.*

/**
 * 验证 使用密钥文件签名
 * public func dsaDoSign(dgst: Array<UInt8>, pri_key_fn: String): DSASIG DSA 数字签名
 * public func dsaDoVerify(dgst: Array<UInt8>, sig: DSASIG, pub_key_fn: String): Int32 DSA 数字签名验证
 **/
@Test
public class BigNumTestE {
    var flag = false
    var path: String = getcwd()
    var input_array: Array<UInt8> = Array<UInt8>()
    var input_file: Array<UInt8> = Array<UInt8>()
    var path_01_pri = "${path}/dsa_test_012_pri.pem"
    var path_01_pub = "${path}/dsa_test_012_pub.pem"
    var path_other_pri = "${path}/dsa_test_012_other_pri.pem"
    var path_other_pub = "${path}/dsa_test_012_other_pub.pem"
    var path_02 = "${path}/dsa_test_012.txt"
    var path_03 = ""

    // 验证: 签名数据
    // dgst: 正常文本  pri_key_fn:正常秘钥文件
    // dgst: 空文本  pri_key_fn:正常秘钥文件
    @TestCase
    public func dsa_test_011():Unit{
        createKey() // 生成秘钥文件
        createInput() // 读取需要签名的文件
        var dsaSin_01: DSASIG = dsaDoSign(input_file, path_01_pri)
        var result_01 = dsaDoVerify(input_file, dsaSin_01, path_01_pub)
        @Expect(result_01,1)

        var dsaSin_02: DSASIG = dsaDoSign(input_file, path_01_pri)
        var result_02 = dsaDoVerify(input_file, dsaSin_02, path_01_pub)
        @Expect(result_02, 1)

        createInputNull() // 读取需要签名的文件-空文件
        try {
            dsaDoSign(input_file, path_01_pri)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        try {
            dsaDoSign(input_file, path_01_pri)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
    }

    // 验证: 签名数据
    // dgst: 正常array  pri_key_fn:正常秘钥文件
    // dgst: 空array  pri_key_fn:正常秘钥文件
    @TestCase
    public func dsa_test_012():Unit{
        createKey() // 生成秘钥文件
        input_array = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,23,54,55,56,57,48,78,89,90] 
        var dsaSin_01: DSASIG = dsaDoSign(input_array, path_01_pri)
        var result_01 = dsaDoVerify(input_array, dsaSin_01, path_01_pub)
        @Expect(result_01,1)

        var dsaSin_02: DSASIG = dsaDoSign(input_array, path_01_pri)
        var result_02 = dsaDoVerify(input_array, dsaSin_02, path_01_pub)
        @Expect(result_02, 1)

        input_array = Array<UInt8>()
        try {
            dsaDoSign(input_array, path_01_pri)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        try {
            dsaDoSign(input_array, path_01_pri)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
    }

    // 验证:  秘钥文件
    // dgst: 正常array  pri_key_fn:空地址
    // dgst: 正常array  pri_key_fn:其他文件类型
    @TestCase
    public func dsa_test_013():Unit{
        createKey() // 生成秘钥文件
        input_array = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,23,54,55,56,57,48,78,89,90] 
        try {
            dsaDoSign(input_array, path_03)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        try {
            dsaDoSign(input_array, path_03)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        // 编译报错
        //var dsaSin_03: DSASIG = dsaDoSign(input_array, path_02)
        //var dsaSin_04: DSASIG = dsaDoSign(input_array, path_02)
    }

    // 验证: 签名和验证数据不一致验证
    // dgst: 签名数据不一致  pri_key_fn:正常秘钥文件
    // dgst: 正常array  pri_key_fn:秘钥文件不一致
    // dgst: 正常array  pri_key_fn:正常秘钥文件  sig:新建一个签名结构
    @TestCase
    public func dsa_test_014():Unit{
        createKey() // 生成秘钥文件
        input_array = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,23,54,55,56,57,48,78,89,90] 
        var other1: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,23,54,55,56,33,48,11,50,22]
        var other2: Array<UInt8> = [49,50,51,52]
        
        var dsaSin_01: DSASIG = dsaDoSign(input_array, path_01_pri)
        try {
            var result_01 = dsaDoVerify(other1, dsaSin_01, path_01_pub)
            @Expect(result_01, 0)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
         
        var dsaSin_02: DSASIG = dsaDoSign(input_array, path_01_pri)
        try {
            var result_02 = dsaDoVerify(other2, dsaSin_02, path_01_pub)
            @Expect(result_02, 0)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
        
        createOtherKey() // 生成另一个秘钥文件
        var dsaSin_03: DSASIG = dsaDoSign(input_array, path_01_pri)
        try {
            dsaDoVerify(input_array, dsaSin_03, path_other_pub)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var dsaSin_04: DSASIG = dsaDoSign(input_array, path_other_pri)
        try {
            dsaDoVerify(input_array, dsaSin_04, path_01_pub)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        var dsaSin_05_other: DSASIG = dsaDoSign(other1, path_other_pri)
        try {
            dsaDoVerify(input_array, dsaSin_05_other, path_01_pub)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
    }

    func createKey() {
        var dsa_01 = dsaNew()
        dsaGenerateParameters(dsa_01, 512)
        dsaGenerateKey(dsa_01)
        // 生成秘钥文件
        pemWriteDsaPri(path_01_pri, dsa_01)
        pemWriteDsaPub(path_01_pub, dsa_01)
    }

    func createOtherKey() {
        var dsa_01 = dsaNew()
        dsaGenerateParameters(dsa_01, 640)
        dsaGenerateKey(dsa_01)
        // 生成秘钥文件
        pemWriteDsaPri(path_other_pri, dsa_01)
        pemWriteDsaPub(path_other_pub, dsa_01)
    }

    func createInput() {
        let pathName: String = "${path}/dsa_02_test.txt"
        var fileData: File = File(pathName, Open(true, true))
        if (fileData.canRead()) {
            input_file = fileData.readToEnd()
            fileData.close()   
        } else {
            println("open fail")
        }
    }

    func createInputNull() {
        let pathName: String = "${path}/dsa_03_test.txt"
        var fileData: File = File(pathName, Open(true, true))
        if (fileData.canRead()) {
            input_file = fileData.readToEnd()
            fileData.close()   
        } else {
            println("open fail")
        }
    }
}