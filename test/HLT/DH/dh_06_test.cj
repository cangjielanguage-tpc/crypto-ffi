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

    // 验证: 
    @TestCase
    public func dh_test_0():Unit{
        
    }
    
    // 验证: 
    @TestCase
    public func dh_test_0():Unit{
        
    }

    // 验证: 
    @TestCase
    public func dh_test_0():Unit{
        
    }

    // 验证: 
    @TestCase
    public func dh_test_0():Unit{
        
    }
}