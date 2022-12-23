//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import dhcj.*
from cryptocj import bignumcj.*
from encoding import base64.*
from cryptocj import utils.*

/**
 * 验证 密钥设置 
 * public func dnSetPQG(dh: DH, p: CPointer<BIGNUM>, q: CPointer<BIGNUM>, g: CPointer<BIGNUM>): Unit 设置 DH 密钥参数
 * public func dhSetKey(dh: DH, pubKey: CPointer<BIGNUM>, privKey: CPointer<BIGNUM>): Unit 设置 DH 公私钥
 *
 **/
@Test
public class DHTestC {
    var flag = false

    // 验证: public func dnSetPQG(dh: DH, p: CPointer<BIGNUM>, q: CPointer<BIGNUM>, g: CPointer<BIGNUM>): Unit 设置 DH 密钥参数
    // 使用自动生成方法中获取的值, 用set方法设置进去后, 对比自动生成和手动设置的DH是否相同
    @TestCase
    public func dh_test_009():Unit{
        var dh_A: DH = dhNew()
        dhGenerateParameters(dh_A, 888, DH_GENERATOR_5)
        dhGenerateKey(dh_A)
        var p_A: CPointer<BIGNUM> = dhGetP(dh_A)
        var g_A: CPointer<BIGNUM> = dhGetG(dh_A)
        var q_A: CPointer<BIGNUM> = dhGetQ(dh_A)
        
        var q_B: CPointer<BIGNUM> = CPointer<BIGNUM>()
        var dh_B: DH = dhNew()
        dnSetPQG(dh_B, p_A, q_B, g_A)
        dhGenerateKey(dh_B)
        var p_B: CPointer<BIGNUM> = dhGetP(dh_B)
        var g_B: CPointer<BIGNUM> = dhGetG(dh_B)
        q_B = dhGetQ(dh_B)

        @Expect(bnCmp(p_A, p_B), 0)
        @Expect(bnCmp(g_A, g_B), 0)

        var dh_C: DH = dhNew()
        dhGenerateParameters(dh_C, 666, DH_GENERATOR_2)
        dhGenerateKey(dh_C)
        var p_C: CPointer<BIGNUM> = dhGetP(dh_C)
        var g_C: CPointer<BIGNUM> = dhGetG(dh_C)
        var q_C: CPointer<BIGNUM> = dhGetQ(dh_C)

        var q_D: CPointer<BIGNUM> = CPointer<BIGNUM>()
        var dh_D: DH = dhNew()
        dnSetPQG(dh_D, p_C, q_D, g_C) 
        dhGenerateKey(dh_D)
        var p_D: CPointer<BIGNUM> = dhGetP(dh_D)
        var g_D: CPointer<BIGNUM> = dhGetG(dh_D)
        q_D = dhGetQ(dh_D)

        @Expect(bnCmp(p_A, p_D) != 0)
        @Expect(bnCmp(g_A, g_D) != 0)
        
        var q_E: CPointer<BIGNUM> = CPointer<BIGNUM>()
        @Expect(bnCmp(q_B, q_E), 0) 
        @Expect(bnCmp(q_D, q_E), 0) // q数字一般为空,应该在密钥生成过程中会有变化,但不知道c侧具体使用过程
    }

    // 验证: public func dhSetKey(dh: DH, pubKey: CPointer<BIGNUM>, privKey: CPointer<BIGNUM>): Unit 设置 DH 公私钥
    // 使用自动生成方法中获取的值, 用set方法设置进去后, 对比自动生成和手动设置的DH是否相同 
    @TestCase
    public func dh_test_010():Unit{
        var dh_A: DH = dhNew()
        dhGenerateParameters(dh_A, 888, DH_GENERATOR_5)
        dhGenerateKey(dh_A)
        var p_A: CPointer<BIGNUM> = dhGetP(dh_A)
        var g_A: CPointer<BIGNUM> = dhGetG(dh_A)
        var q_A: CPointer<BIGNUM> = dhGetQ(dh_A)
        var pub_key_A: CPointer<BIGNUM>  = dhGetPubKey(dh_A)
        var pri_key_A: CPointer<BIGNUM>  = dhGetPrivKey(dh_A)

        var dh_B: DH = dhNew()
        dnSetPQG(dh_B, p_A, q_A, g_A)
        dhGenerateKey(dh_B)
        var p_B: CPointer<BIGNUM> = dhGetP(dh_B)
        var g_B: CPointer<BIGNUM> = dhGetG(dh_B)
        var q_B: CPointer<BIGNUM> = dhGetQ(dh_B)
        var pub_key_B: CPointer<BIGNUM>  = dhGetPubKey(dh_B)
        var pri_key_B: CPointer<BIGNUM>  = dhGetPrivKey(dh_B)
        @Expect(bnCmp(p_A, p_B), 0) 
        @Expect(bnCmp(g_A, g_B), 0)
        @Expect(bnCmp(q_A, q_B), 0) 
        @Expect(bnCmp(pub_key_A, pub_key_B) != 0)
        @Expect(bnCmp(pri_key_A, pri_key_B) != 0)

        var dh_C: DH = dhNew()
        dhGenerateParameters(dh_C, 666, DH_GENERATOR_2)
        dhGenerateKey(dh_C)
        var p_C: CPointer<BIGNUM> = dhGetP(dh_C)
        var g_C: CPointer<BIGNUM> = dhGetG(dh_C)
        var q_C: CPointer<BIGNUM> = dhGetQ(dh_C)
        var pub_key_C: CPointer<BIGNUM>  = dhGetPubKey(dh_C)
        var pri_key_C: CPointer<BIGNUM>  = dhGetPrivKey(dh_C)

        var dh_D: DH = dhNew()
        dnSetPQG(dh_D, p_C, q_C, g_C) 
        dhGenerateKey(dh_D)
        var p_D: CPointer<BIGNUM> = dhGetP(dh_D)
        var g_D: CPointer<BIGNUM> = dhGetG(dh_D)
        var q_D: CPointer<BIGNUM> = dhGetQ(dh_D)
        var pub_key_D: CPointer<BIGNUM>  = dhGetPubKey(dh_D)
        var pri_key_D: CPointer<BIGNUM>  = dhGetPrivKey(dh_D)

        @Expect(bnCmp(p_A, p_D) != 0)
        @Expect(bnCmp(g_A, g_D) != 0)

        @Expect(bnCmp(pub_key_C, pub_key_D) != 0)
        @Expect(bnCmp(pri_key_C, pri_key_D) != 0)

        var q_E: CPointer<BIGNUM> = CPointer<BIGNUM>()
        @Expect(bnCmp(q_B, q_E), 0) 
        @Expect(bnCmp(q_D, q_E), 0) // q数字一般为空,应该在密钥生成过程中会有变化,但不知道c侧具体使用过程
    }

    // 验证: 空值验证
    @TestCase
    public func dh_test_011():Unit{
        var dh_A: DH = dhNew()
        dhGenerateParameters(dh_A, 888, DH_GENERATOR_5)
        dhGenerateKey(dh_A)
        var p_A: CPointer<BIGNUM> = dhGetP(dh_A)
        var g_A: CPointer<BIGNUM> = dhGetG(dh_A)
        var q_A: CPointer<BIGNUM> = dhGetQ(dh_A)
        var pub_key_A: CPointer<BIGNUM>  = dhGetPubKey(dh_A)
        var pri_key_A: CPointer<BIGNUM>  = dhGetPrivKey(dh_A)

        var nullNum: CPointer<BIGNUM> = CPointer<BIGNUM>()
        try {
            var dh_B_1: DH = dhNew()
            dnSetPQG(dh_B_1, nullNum, q_A, g_A) 
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false
        
        var dh_B_2: DH = dhNew()
        dnSetPQG(dh_B_2, p_A, nullNum, g_A) 

        try {
            var dh_B_3: DH = dhNew()
            dnSetPQG(dh_B_3, p_A, q_A, nullNum)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        var dh_B_4: DH = dhNew()
        dhSetKey(dh_B_4, nullNum, pri_key_A)
        var dh_B_5: DH = dhNew()
        dhSetKey(dh_B_5, pub_key_A, nullNum)   
    }
}