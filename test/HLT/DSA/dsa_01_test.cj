//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import dsacj.*
from std import os.posix.*

/**
 * 验证 生成密钥和获取密钥信息
 * public func dsaGenerateParameters(dsa: DSA, bits: Int32): Unit 生成密钥参数
 * public func dsaGenerateKey(dsa: DSA): Unit 根据密钥参数生成公私钥
 * public func dsaSize(dsa: DSA): Int32 获取 DSA 密钥长度的字节数
 * public func dsaPrint(dsa: DSA): Int32 将 DSA 密钥及相关参数输出
 * 
 **/
@Test
public class DSATestA {
    var flag = false
    // 验证: func dsaGenerateParameters(dsa: DSA, bits: Int32): Unit 生成密钥参数
    // 1.bits为512  2.bits为1024  3.bits为0  4.bits为1100  5.bits为600  6.bits为640
    @TestCase
    public func dsa_test_001():Unit{
        var dsa_01 = dsaNew()
        dsaGenerateParameters(dsa_01, 512)
        var print_result_01 = dsaPrint(dsa_01)
        //@Expect(print_result_01, 1)

        var dsa_02 = dsaNew()
        dsaGenerateParameters(dsa_02, 1024)
        var print_result_02 = dsaPrint(dsa_02)
        //@Expect(print_result_02, 1)

        var dsa_03 = dsaNew()
        try {
            dsaGenerateParameters(dsa_03, 0)
        } catch (ex: Exception) {
            flag = true   
        }
        @Expect(flag)
        flag = false
        var print_result_03 = dsaPrint(dsa_03)
        //@Expect(print_result_03, 1)

        var dsa_04 = dsaNew()
        try {
            dsaGenerateParameters(dsa_04, 1100)
        } catch (ex: Exception) {
            flag = true   
        }
        @Expect(flag)
        flag = false
        dsaPrint(dsa_04)

        var dsa_05 = dsaNew()
        try {
            dsaGenerateParameters(dsa_05, 600)
        } catch (ex: Exception) {
            flag = true   
        }
        @Expect(flag)
        flag = false
        dsaPrint(dsa_05)

        var dsa_06 = dsaNew()
        dsaGenerateParameters(dsa_06, 640)
        dsaPrint(dsa_06)
    }

    // 验证: func dsaGenerateKey(dsa: DSA): Unit 根据密钥参数生成公私钥
    // 1.正常有密钥参数的dsa 2.空的dsa  3.释放过的dsa(编译报错)
    @TestCase
    public func dsa_test_002():Unit{
        var dsa_01 = dsaNew()
        dsaGenerateParameters(dsa_01, 512)
        dsaGenerateKey(dsa_01)
        var print_result_01 = dsaPrint(dsa_01)
        //@Expect(print_result_01, 1)

       // var dsa_02 = dsaNew()
        //0.35.6版本dsaGenerateKey方法检测空dsa会coredump
        //dsaGenerateKey(dsa_02)
        //var print_result_02 = dsaPrint(dsa_02)
        //@Expect(print_result_02, 1)
    }
}