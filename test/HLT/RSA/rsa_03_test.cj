//3rd_party_lib:cryptocj/build/cryptocj
//data_file:rsa_test_010_pri.pem
//data_file:rsa_test_010_pub.pem
//data_file:rsa_test_011_pri.txt
//data_file:rsa_test_011_pub.txt
//data_file:rsa_test_012_pri.pem
//data_file:rsa_test_012_pub.pem
//data_file:rsa_test_013_pub.pem

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import rsacj.*
from std import fs.*
from std import os.posix.*
from cryptocj import utils.*

/**
 * 验证 密钥文件生成和读取
 * public func pemWriteRsaPub(pub_key_fn: String, rsa: RSA, isPrint: Bool, format: Int32): Unit 生成 RSA 公钥 pem 文件
 * public func pemWriteRsaPri(pub_key_fn: String, rsa: RSA, isPrint: Bool): Unit 生成 RSA 私钥 pem 文件
 * public func pemReadRsaPri(pri_key_fn: String, isPrint: Bool): RSA 从私钥文件读取 RSA 私钥
 * public func pemReadRsaPub(pub_key_fn: String, isPrint: Bool, format: Int32): RSA 从公钥文件读取 RSA 公钥
 *
 **/
@Test
public class RSATestC {
    var flag = false
    var path: String = getcwd()

    // 验证: 密钥文件生成和读取
    // 验证文件路径: 1.空路径  2.正常路径  3.非.pem后缀文件路径
    @TestCase
    public func rsa_test_011():Unit{
        var path_01_pri = "${path}/rsa_test_010_pri.pem"
        var path_01_pub = "${path}/rsa_test_010_pub.pem"
        var path_03 = ""

        var rsa_01 = rsaNew()
        rsaGenerateKey(rsa_01, 512)
        @Expect(rsaCheckKey(rsa_01), 1)

        // 私钥
        // 正确路径
        pemWriteRsaPri(path_01_pri, rsa_01, true)
        var rsaRead_01 = pemReadRsaPri(path_01_pri, true)
        @Expect(rsaCheckKey(rsaRead_01), 1)

        pemWriteRsaPri(path_01_pri, rsa_01, false)
        var rsaRead_02 = pemReadRsaPri(path_01_pri, false)
        @Expect(rsaCheckKey(rsaRead_02), 1)

        // 公钥
        // 正确路径
        pemWriteRsaPub(path_01_pub, rsa_01, true, 1)
        var rsaRead_03 = pemReadRsaPub(path_01_pub, true, 1)
        @Expect(rsaCheckKey(rsaRead_03), 0) //只有公钥时 检测返回0

        pemWriteRsaPub(path_01_pub, rsa_01, false, 1)
        var rsaRead_04 = pemReadRsaPub(path_01_pub, false, 1)
        @Expect(rsaCheckKey(rsaRead_04), 0) //只有公钥时 检测返回0

        // 私钥 
        // 空路径
        try {
            pemWriteRsaPri(path_03, rsa_01, true)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
        try {
            var rsaRead_05 = pemReadRsaPri(path_03, true)
            @Expect(rsaCheckKey(rsaRead_05), 1)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        // 公钥
        // 空路径
        try {
            pemWriteRsaPub(path_03, rsa_01, false, 1)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
        try {
            var rsaRead_06 = pemReadRsaPub(path_03, false, 1)
            @Expect(rsaCheckKey(rsaRead_06), 1)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
    }

    // 验证: 密钥文件生成和读取
    // 验证文件路径: 1.空路径  2.正常路径  3.非.pem后缀文件路径
    @TestCase
    public func rsa_test_012():Unit{
        var path_01_pri = "${path}/rsa_test_011_pri.txt"
        var path_01_pub = "${path}/rsa_test_011_pub.txt"

        var rsa_01 = rsaNew()
        rsaGenerateKey(rsa_01, 512)
        @Expect(rsaCheckKey(rsa_01), 1)

        // 私钥
        // 非私钥格式文件 预期应该是非.pem 格式不可用, 但实际情况是什么格式文件都可以
        try {
            pemWriteRsaPri(path_01_pri, rsa_01, true)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
        try {
            var rsaRead_01 = pemReadRsaPri(path_01_pri, true)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        // 公钥
        // 非公钥格式文件 预期应该是非.pem 格式不可用, 但实际情况是什么格式文件都可以
        try {
            pemWriteRsaPub(path_01_pub, rsa_01, true, 1)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
        try {
            var rsaRead_02 = pemReadRsaPub(path_01_pub, true, 1)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
    }

    // 验证: 密钥文件生成和读取
    // 验证空rsa 
    @TestCase
    public func rsa_test_013():Unit{
        var path_01_pri = "${path}/rsa_test_012_pri.pem"
        var path_01_pub = "${path}/rsa_test_012_pub.pem"

        // 写入空rsa 和 从空文件中读取
        var rsa_01 = rsaNew()
        // 私钥
        try {
            pemWriteRsaPri(path_01_pri, rsa_01, true)
            var rsaRead_01 = pemReadRsaPri(path_01_pri, true)
            @Expect(rsaCheckKey(rsaRead_01), 1)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        // 公钥
        try {
            pemWriteRsaPub(path_01_pub, rsa_01, false, 1)
            var rsaRead_02 = pemReadRsaPub(path_01_pub, true, 1)
            @Expect(rsaCheckKey(rsaRead_02), 1)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
    }

    // 验证: 生成公钥文件
    // 验证生成时format:  1. 0  2. 1  3. 100  4.生成和读取格式不同
    @TestCase
    public func rsa_test_014():Unit{
        var path_01_pub = "${path}/rsa_test_013_pub.pem"

        var rsa_01 = rsaNew()
        rsaGenerateKey(rsa_01, 640)
        @Expect(rsaCheckKey(rsa_01), 1)

        pemWriteRsaPub(path_01_pub, rsa_01, true, 0)
        var rsaRead_01 = pemReadRsaPub(path_01_pub, true, 0)
        @Expect(rsaCheckKey(rsaRead_01), 0) //读取的只有公钥

        pemWriteRsaPub(path_01_pub, rsa_01, false, 1)
        var rsaRead_02 = pemReadRsaPub(path_01_pub, false, 1)
        @Expect(rsaCheckKey(rsaRead_02), 0) //读取的只有公钥

        pemWriteRsaPub(path_01_pub, rsa_01, false, 100)
        var rsaRead_03 = pemReadRsaPub(path_01_pub, false, 100)
        @Expect(rsaCheckKey(rsaRead_03), 0) //读取的只有公钥

        //pemWriteRsaPub(path_01_pub, rsa_01, false, 0)
        //var rsaRead_04 = pemReadRsaPub(path_01_pub, false, 1) 
        //@Expect(rsaCheckKey(rsaRead_04), 1) // 无法验证,会出现coredump
    }
}