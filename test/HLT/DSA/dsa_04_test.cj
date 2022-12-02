//3rd_party_lib:cryptocj/build/cryptocj
//data_file:dsa_test_009_pri.pem
//data_file:dsa_test_009_pub.pem
//data_file:dsa_test_009_para.pem
//data_file:dsa_test_009.txt

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import dsacj.*
from std import fs.*
from std import os.posix.*

/**
 * 验证 密钥文件生成和读取
 * public func pemWriteDsaPub(pub_key_fn: String, dsa: DSA, isPrint: Bool): Unit 生成 DSA 公钥 pem 文件
 * public func pemWriteDsaPri(pub_key_fn: String, dsa: DSA, isPrint: Bool): Unit 生成 DSA 私钥 pem 文件
 * public func pemWriteDsaPara(pub_key_fn: String, dsa: DSA, isPrint: Bool): Unit 生成 DSA 密钥参数 pem 文件
 * public func pemReadDsaPri(pri_key_fn: String, isPrint: Bool): DSA 从私钥文件读取 DSA 私钥
 * public func pemReadDsaPub(pub_key_fn: String, isPrint: Bool): DSA 从公钥文件读取 DSA 公钥
 **/
@Test
public class BigNumTestD {
    var flag = false
    var path: String = getcwd()
    var input_string: Array<UInt8> = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,23,54,55,56,57,48,78,89,90]

    // 验证: 生成和读取组合
    // 1.pub_key_fn路径为""  pub_key_fn路径为指定其他文件名  pub_key_fn正常路径
    // 2.正常dsa  空dsa
    @TestCase
    public func dsa_test_009():Unit{
        var path_01_pri = "${path}/dsa_test_009_pri.pem"
        var path_01_pub = "${path}/dsa_test_009_pub.pem"
        var path_01_para = "${path}/dsa_test_009_para.pem"
        var path_02 = "${path}/dsa_test_009.txt"
        var path_03 = ""
        var dsa_01 = dsaNew()
        dsaGenerateParameters(dsa_01, 512)
        dsaGenerateKey(dsa_01)

        // 私钥
        // 正确路径
        pemWriteDsaPri(path_01_pri, dsa_01, true)
        var dsaRead_01 = pemReadDsaPri(path_01_pri, true)
        //@Expect(dsaRead_01.getDsa(), dsaData_01)

        pemWriteDsaPri(path_01_pri, dsa_01, false)
        var dsaRead_02 = pemReadDsaPri(path_01_pri, false)
        //@Expect(dsaRead_02.getDsa(), dsaData_01)

        //公钥
        // 正确路径
        pemWriteDsaPub(path_01_pub, dsa_01, true)
        var dsaRead_03 = pemReadDsaPub(path_01_pub, true)
        //@Expect(dsaRead_03.getDsa(), dsaData_01)

        pemWriteDsaPub(path_01_pub, dsa_01, false)
        var dsaRead_04 = pemReadDsaPub(path_01_pub, false)
        //@Expect(dsaRead_04.getDsa(), dsaData_01)

        //参数
        // 正确路径
        pemWriteDsaPara(path_01_para, dsa_01, true)
        pemWriteDsaPara(path_01_para, dsa_01, false)

        //非私钥格式文件
        // 预期应该是非.pem 格式不可用, 但实际情况是什么格式文件都可以
        var result_01 = writeDsa(0, path_02, true)
        var resultRead_01 = pemReadDsaPri(path_01_pri, true)
        @Expect(result_01,false)
        var result_02 = writeDsa(0, path_02, false)
        var resultRead_02 = pemReadDsaPri(path_01_pri, true)

        @Expect(result_02,false)
        var result_03 = writeDsa(0, path_03, true)
        @Expect(result_03,false)
        var result_04 = writeDsa(0, path_03, false)
        @Expect(result_04,false)

        //非公钥格式文件
        var result_05 = writeDsa(1, path_02, true)
        var resultRead_05 = pemReadDsaPub(path_01_pub, true)
        @Expect(result_05,false)
        var result_06 = writeDsa(1, path_02, false)
        var resultRead_06 = pemReadDsaPub(path_01_pub, true)
        @Expect(result_06,false)
        var result_07 = writeDsa(1, path_03, true)
        @Expect(result_07,false)
        var result_08 = writeDsa(1, path_03, false)
        @Expect(result_08,false)

        //非参数格式文件
        var result_09 = writeDsa(2, path_02, true)
        @Expect(result_09,false)
        var result_10 = writeDsa(2, path_02, false)
        @Expect(result_10,false)
        var result_11 = writeDsa(2, path_03, true)
        @Expect(result_11,false)
        var result_12 = writeDsa(2, path_03, false)
        @Expect(result_12,false)
    }

    // 验证: 空dsa
    @TestCase
    public func dsa_test_010():Unit{
        var path_01_pri = "${path}/dsa_test_009_pri.pem"
        var path_01_pub = "${path}/dsa_test_009_pub.pem"
        var path_01_para = "${path}/dsa_test_009_para.pem"
        var dsa_01 = dsaNew()
        
        // 私钥-正常报出异常信息:DSA private key file generation failed!
        try {
            pemWriteDsaPri(path_01_pri, dsa_01, true)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false

        // 公钥-直接编译报错
        /*
        try {
            pemWriteDsaPub(path_01_pub, dsa_01, true)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
        */

        //参数-正常报出异常信息: DSA key parameter file generation failed!
        try {
            pemWriteDsaPara(path_01_para, dsa_01, true)
        } catch (ex: Exception) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
    }

    // num: 0私钥 1公钥 2参数
    func writeDsa(num: Int32, path:String, isPrint:Bool): Bool {
        var dsa_01 = dsaNew()
        dsaGenerateParameters(dsa_01, 512)
        dsaGenerateKey(dsa_01)
        var dsaData_01 = dsa_01.getDsa()
        if (num == 0) {
            try {
                pemWriteDsaPri(path, dsa_01, isPrint)
                return true
            } catch (ex: Exception) {
                return false
            }
        } else if (num == 1) {
            try {
                pemWriteDsaPub(path, dsa_01, isPrint)
                return true
            } catch (ex: Exception) {
                println(ex)
                return false
            }
        } else if (num == 2) {
            try {
                pemWriteDsaPara(path, dsa_01, isPrint)
                return true
            } catch (ex: Exception) {
                println(ex)
                return false
            }
        } else {
            return false
        }
    }
}