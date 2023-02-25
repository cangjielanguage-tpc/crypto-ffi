//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import dhcj.*
from cryptocj import bignumcj.*
from encoding import base64.*
from cryptocj import utils.*

/**
 * 验证 密钥生成和检查
 * public func dhNew(): DH 生成 DH 数据结构
 * public func dhSize(dh: DH): Int32 获取 DH 密钥长度的字节数
 * public func dhGenerateParameters(dh: DH, prime_len: Int32, generator: DHGENERATOR): Unit 生成 DH 密钥参数
 * public func dhGenerateKey(dh: DH): Unit 生成 DH 公私钥
 *
 * public func dhGetP(dh: DH): CPointer<BIGNUM> 获取 DH 密钥参数素数
 * public func dhGetQ(dh: DH): CPointer<BIGNUM> 获取 DH 密钥参数素数
 * public func dhGetG(dh: DH): CPointer<BIGNUM> 获取 DH 密钥参数生成器
 * public func dhGetPrivKey(dh: DH): CPointer<BIGNUM> 获取 DH 私钥
 * public func dhGetPubKey(dh: DH): CPointer<BIGNUM> 获取 DH 公钥
 * public func dhCheck(dh: DH): Unit 检查 DH 密钥
 * public func dhCheckPubKey(dh: DH, pub_key: CPointer<BIGNUM>): Unit 检查公钥
 * 
 * public func dhParamsPrint(x: DH): Unit 打印 DH 密钥参数
 * 
 **/
@Test
public class DHTestA {
    var flag = false

    // 验证: 创建-获取长度-检查-打印   创建-生成参数-获取长度-检查-打印  创建-生成参数-检查-生成公私钥-创建空大数-检查公钥-获取公钥赋值-检查公钥 
    @TestCase
    public func dh_test_001():Unit{
        var dh_01:DH = dhNew()
        //@Expect(dhSize(dh_01), -1) 

        var dh_02:DH = dhNew()
        dhGenerateParameters(dh_02, 513, DH_GENERATOR_2)
        @Expect(dhSize(dh_02), 65)
        dhCheck(dh_02)
        dhParamsPrint(dh_02)

        var dh_03:DH = dhNew()
        dhGenerateParameters(dh_03, 888, DH_GENERATOR_5)
        dhGenerateKey(dh_03)
        @Expect(dhSize(dh_03), 111)
        var pub_key: CPointer<BIGNUM> = CPointer<BIGNUM>()
        try {
            dhCheckPubKey(dh_03, pub_key) 
        }catch(e: CryptoException) {
            println(e)
        }  
        pub_key = dhGetPubKey(dh_03)
        dhCheckPubKey(dh_03, pub_key)
    }
    
    // 验证: public func dhGenerateParameters(dh: DH, prime_len: Int32, generator: DHGENERATOR): Unit 生成 DH 密钥参数
    // 验证: prime_len 1. -512  2.0  3.10  4.666  5.10000  6.2147483647 
    @TestCase
    public func dh_test_002():Unit{
        var dh_01:DH = dhNew()
        var pub_key_01: CPointer<BIGNUM> = CPointer<BIGNUM>()
        try {
            dhGenerateParameters(dh_01, -512, DH_GENERATOR_5)
            dhGenerateKey(dh_01)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        try {
            dhGenerateParameters(dh_01, 0, DH_GENERATOR_5)
            dhGenerateKey(dh_01)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        try {
            dhGenerateParameters(dh_01, 10, DH_GENERATOR_5)
            dhGenerateKey(dh_01)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        dhGenerateParameters(dh_01, 666, DH_GENERATOR_5)
        dhGenerateKey(dh_01)
        @Expect(dhSize(dh_01), 84)
        pub_key_01 = dhGetPubKey(dh_01)
        dhCheckPubKey(dh_01, pub_key_01)

        //dhGenerateParameters(dh_01, 10000, DH_GENERATOR_5) // ???较大数字时时间波动很大, 可能时中间有随机数值的情况
        //dhGenerateKey(dh_01)
        //@Expect(dhSize(dh_01), 1250)
        //pub_key_01 = dhGetPubKey(dh_01)
        //dhCheckPubKey(dh_01, pub_key_01)

        try {
            dhGenerateParameters(dh_01, 2147483647, DH_GENERATOR_5)
            dhGenerateKey(dh_01)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false
    }

    // 验证: public func dhGenerateParameters(dh: DH, prime_len: Int32, generator: DHGENERATOR): Unit 生成 DH 密钥参数
    // 验证: generator 1.DH_GENERATOR_2  2.DH_GENERATOR_3  3.DH_GENERATOR_5
    @TestCase
    public func dh_test_003():Unit{
        var dh_01:DH = dhNew()
        var pub_key_01: CPointer<BIGNUM> = CPointer<BIGNUM>()
        dhGenerateParameters(dh_01, 666, DH_GENERATOR_2)
        dhGenerateKey(dh_01)
        @Expect(dhSize(dh_01), 84)
        pub_key_01 = dhGetPubKey(dh_01)
        dhCheckPubKey(dh_01, pub_key_01)

        var dh_02:DH = dhNew()
        var pub_key_02: CPointer<BIGNUM> = CPointer<BIGNUM>()
        dhGenerateParameters(dh_02, 666, DH_GENERATOR_3)
        dhGenerateKey(dh_02)
        @Expect(dhSize(dh_02), 84)
        pub_key_02 = dhGetPubKey(dh_02)
        dhCheckPubKey(dh_02, pub_key_02)

        var dh_03:DH = dhNew()
        var pub_key_03: CPointer<BIGNUM> = CPointer<BIGNUM>()
        dhGenerateParameters(dh_03, 666, DH_GENERATOR_5)
        dhGenerateKey(dh_03)
        @Expect(dhSize(dh_03), 84)
        pub_key_03 = dhGetPubKey(dh_03)
        dhCheckPubKey(dh_03, pub_key_03)
    }

    // 验证: public func dhCheck(dh: DH): Unit 检查 DH 密钥  -- 空DH会crash
    // 验证: public func dhCheckPubKey(dh: DH, pub_key: CPointer<BIGNUM>): Unit 检查公钥
    // 验证dh和pub_key: 1.dh空, pub_key空  2.dh正常, pub_key空  3.dh空, pub_key赋值  4.dh1和dh2的pub_key 素数不同  5.dh1和dh2的pub_key 构造器不同 
    @TestCase
    public func dh_test_004():Unit{
        var dh_01:DH = dhNew()
        var pub_key_01: CPointer<BIGNUM> = CPointer<BIGNUM>()
        //dhCheck(dh_01)// c侧crash

        var dh_02:DH = dhNew()
        var pub_key_02: CPointer<BIGNUM> = CPointer<BIGNUM>()
        dhGenerateParameters(dh_02, 666, DH_GENERATOR_3)
        dhGenerateKey(dh_02)
        @Expect(dhSize(dh_02), 84)
        dhCheck(dh_02)
        try {
             dhCheckPubKey(dh_02, pub_key_02)
        }catch(e: CryptoException) {
            println(e)
        }

        var dh_03:DH = dhNew()
        var pub_key_03: CPointer<BIGNUM> = bnNew()
        bnSetWord(pub_key_03, 100)
        //dhCheck(dh_03)// c侧crash
        //dhCheckPubKey(dh_03, pub_key_03) // c侧crash
    }

    // 验证: public func dhCheckPubKey(dh: DH, pub_key: CPointer<BIGNUM>): Unit 检查公钥
    // 验证dh和pub_key: 1.dh空, pub_key空  2.dh正常, pub_key空  3.dh空, pub_key赋值  4.dh1和dh2的pub_key 素数不同  5.dh1和dh2的pub_key 构造器不同
    @TestCase
    public func dh_test_005():Unit{
        var dh_04:DH = dhNew()
        var pub_key_04: CPointer<BIGNUM> = CPointer<BIGNUM>()
        dhGenerateParameters(dh_04, 666, DH_GENERATOR_5)
        dhGenerateKey(dh_04)
        @Expect(dhSize(dh_04), 84)
        pub_key_04 = dhGetPubKey(dh_04)

        var dh_04_other:DH = dhNew()
        var pub_key_04_other: CPointer<BIGNUM> = CPointer<BIGNUM>()
        dhGenerateParameters(dh_04_other, 555, DH_GENERATOR_5)
        dhGenerateKey(dh_04_other)
        @Expect(dhSize(dh_04_other), 70)
        pub_key_04_other = dhGetPubKey(dh_04_other)
        
        @Expect(bnCmp(pub_key_04, pub_key_04_other) != 0) //确认两个公钥不同

        var dh_05_2:DH = dhNew()
        var pub_key_05_2: CPointer<BIGNUM> = CPointer<BIGNUM>()
        dhGenerateParameters(dh_05_2, 666, DH_GENERATOR_2)
        dhGenerateKey(dh_05_2)
        @Expect(dhSize(dh_05_2), 84)
        pub_key_05_2 = dhGetPubKey(dh_05_2)
        
        var dh_05_3:DH = dhNew()
        var pub_key_05_3: CPointer<BIGNUM> = CPointer<BIGNUM>()
        dhGenerateParameters(dh_05_3, 666, DH_GENERATOR_3)
        dhGenerateKey(dh_05_3)
        @Expect(dhSize(dh_05_3), 84)
        pub_key_05_3 = dhGetPubKey(dh_05_3)
        
        var dh_05_5:DH = dhNew()
        var pub_key_05_5: CPointer<BIGNUM> = CPointer<BIGNUM>()
        dhGenerateParameters(dh_05_5, 666, DH_GENERATOR_5)
        dhGenerateKey(dh_05_5)
        @Expect(dhSize(dh_05_5), 84)
        pub_key_05_5 = dhGetPubKey(dh_05_5)

        @Expect(bnCmp(pub_key_05_2, pub_key_05_3) != 0) //确认公钥不同
        @Expect(bnCmp(pub_key_05_2, pub_key_05_5) != 0) //确认公钥不同
        @Expect(bnCmp(pub_key_05_3, pub_key_05_5) != 0) //确认公钥不同
    }
}