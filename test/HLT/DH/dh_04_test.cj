//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import dhcj.*
from cryptocj import bignumcj.*
from encoding import base64.*
from cryptocj import utils.*

/**
 * 验证 共享密钥计算
 * public func dhComputeKey(key: Array<UInt8>, pub_key: CPointer<BIGNUM>, dh: DH): (Int32, Array<UInt8>) 计算共享密钥，用于数据交换。去除前导零字节
 * public func dhComputePaddeKey(key: Array<UInt8>, pub_key: CPointer<BIGNUM>, dh: UInt64): (Int32, Array<UInt8>) 计算共享密钥，用于数据交换。保留前导零字节
 * 
 **/
@Test
public class DHTestD {
    var flag = false

    // 验证: public func dhComputeKey(key: Array<UInt8>, pub_key: CPointer<BIGNUM>, dh: DH): (Int32, Array<UInt8>) 计算共享密钥，用于数据交换。去除前导零字节
    // personA 素数p 构造器q  自选素数a  生成公钥A  获得公钥B 计算共享密钥S
    // personB 素数p 构造器q  自选素数b  生成公钥B  获得公钥A 计算共享密钥S
    // 素数p 构造器q 公钥A 公钥B 四个参数是共享的
    // 目前从网上查找的信息来看, 素数 q 是不能手动设置值的, 由算法内部自动生成
    @TestCase
    public func dh_test_012():Unit{ 
        var dh_A: DH = dhNew()
        dhGenerateParameters(dh_A, 888, DH_GENERATOR_5) 
        dhGenerateKey(dh_A)
        var p: CPointer<BIGNUM> = dhGetP(dh_A)
        var g: CPointer<BIGNUM> = dhGetG(dh_A)
        var q_A: CPointer<BIGNUM> = dhGetQ(dh_A)
        var pub_key_A: CPointer<BIGNUM>  = dhGetPubKey(dh_A)
        var pri_key_A: CPointer<BIGNUM>  = dhGetPrivKey(dh_A)

        var q_B: CPointer<BIGNUM> = CPointer<BIGNUM>()
        var dh_B: DH = dhNew()
        dnSetPQG(dh_B, p, q_B, g) 
        dhGenerateKey(dh_B)
        var p_B: CPointer<BIGNUM> = dhGetP(dh_B)
        var g_B: CPointer<BIGNUM> = dhGetG(dh_B)
        var q_B_get: CPointer<BIGNUM> = dhGetQ(dh_B)
        var pub_key_B: CPointer<BIGNUM>  = dhGetPubKey(dh_B)
        var pri_key_B: CPointer<BIGNUM>  = dhGetPrivKey(dh_B)

        var key_A: SHAREMALLOC = SHAREMALLOC(dh_A)
        var key_B: SHAREMALLOC = SHAREMALLOC(dh_B)
        var (len1, sharekey_A) = dhComputeKey(key_A, pub_key_B, dh_A)
        var (len2, sharekey_B) = dhComputeKey(key_B, pub_key_A, dh_B)

        @Expect(sharekey_A, sharekey_B)
    }

    // 验证: public func dhComputePaddeKey(key: Array<UInt8>, pub_key: CPointer<BIGNUM>, dh: DH): (Int32, Array<UInt8>) 计算共享密钥，用于数据交换。去除前导零字节
    // personA 素数p 构造器q  自选素数a  生成公钥A  获得公钥B 计算共享密钥S
    // personB 素数p 构造器q  自选素数b  生成公钥B  获得公钥A 计算共享密钥S
    // 素数p 构造器q 公钥A 公钥B 四个参数是共享的
    @TestCase
    public func dh_test_013():Unit{

        var dh_A: DH = dhNew()
        dhGenerateParameters(dh_A, 513, DH_GENERATOR_5) // 已解决issue:当素数长度为513时共享密钥生成为空
        dhGenerateKey(dh_A)
        var p: CPointer<BIGNUM> = dhGetP(dh_A)
        var g: CPointer<BIGNUM> = dhGetG(dh_A)
        var q_A: CPointer<BIGNUM> = dhGetQ(dh_A)
        var pub_key_A: CPointer<BIGNUM>  = dhGetPubKey(dh_A)
        var pri_key_A: CPointer<BIGNUM>  = dhGetPrivKey(dh_A)

        var q_B: CPointer<BIGNUM> = CPointer<BIGNUM>()
        var dh_B: DH = dhNew()
        dnSetPQG(dh_B, p, q_B, g) 
        dhGenerateKey(dh_B)
        var p_B: CPointer<BIGNUM> = dhGetP(dh_B)
        var g_B: CPointer<BIGNUM> = dhGetG(dh_B)
        var q_B_get: CPointer<BIGNUM> = dhGetQ(dh_B)
        var pub_key_B: CPointer<BIGNUM>  = dhGetPubKey(dh_B)
        var pri_key_B: CPointer<BIGNUM>  = dhGetPrivKey(dh_B)

        var key_A: SHAREMALLOC = SHAREMALLOC(dh_A)
        var key_B: SHAREMALLOC = SHAREMALLOC(dh_B)
        var (len1, sharekey_A) = dhComputePaddeKey(key_A, pub_key_B, dh_A)
        var (len2, sharekey_B) = dhComputePaddeKey(key_B, pub_key_A, dh_B)

        @Expect(sharekey_A, sharekey_B)
    }

    // 验证: 素数p 不同的情况
    @TestCase
    public func dh_test_014():Unit{
        var dh_A: DH = dhNew()
        dhGenerateParameters(dh_A, 888, DH_GENERATOR_5)
        dhGenerateKey(dh_A)
        var p_A: CPointer<BIGNUM> = dhGetP(dh_A)
        var g_A: CPointer<BIGNUM> = dhGetG(dh_A)
        var q_A: CPointer<BIGNUM> = dhGetQ(dh_A)
        var pub_key_A: CPointer<BIGNUM>  = dhGetPubKey(dh_A)
        var pri_key_A: CPointer<BIGNUM>  = dhGetPrivKey(dh_A)

        var dh_other: DH = dhNew() //提供符合格式的素数p,注意位数最好相同, 不同位数在计算时会报长度错误
        dhGenerateParameters(dh_other, 888, DH_GENERATOR_5)
        dhGenerateKey(dh_other)
        var p_other: CPointer<BIGNUM> = dhGetP(dh_other)

        var q_B: CPointer<BIGNUM> = CPointer<BIGNUM>()
        var dh_B: DH = dhNew()
        dnSetPQG(dh_B, p_other, q_B, g_A) 
        dhGenerateKey(dh_B)
        var p_B: CPointer<BIGNUM> = dhGetP(dh_B)
        var g_B: CPointer<BIGNUM> = dhGetG(dh_B)
        var q_B_get: CPointer<BIGNUM> = dhGetQ(dh_B)
        var pub_key_B: CPointer<BIGNUM>  = dhGetPubKey(dh_B)
        var pri_key_B: CPointer<BIGNUM>  = dhGetPrivKey(dh_B)

        var key_A: SHAREMALLOC = SHAREMALLOC(dh_A)
        var key_B: SHAREMALLOC = SHAREMALLOC(dh_B)
        try {
            var (len1, sharekey_A) = dhComputeKey(key_A, pub_key_B, dh_A)
            var (len2, sharekey_B) = dhComputeKey(key_B, pub_key_A, dh_B)
            @Expect((sharekey_A == sharekey_B), false)
        }catch(e: Exception) { //因为是两个不同的DH, 随机的素数长度可能会不一致,计算密钥时可能会报边界溢出的异常
            println(e)
        }

        try {
            var (len3, sharekey_C) = dhComputePaddeKey(key_A, pub_key_B, dh_A)
            var (len4, sharekey_D) = dhComputePaddeKey(key_B, pub_key_A, dh_B)
            @Expect((sharekey_C == sharekey_D), false)
        }catch(e: Exception) {
            println(e)
        }
    }

    // 验证: 构造器g 不同的情况
    @TestCase
    public func dh_test_015():Unit{
        var dh_A: DH = dhNew()
        dhGenerateParameters(dh_A, 888, DH_GENERATOR_5)
        dhGenerateKey(dh_A)
        var p_A: CPointer<BIGNUM> = dhGetP(dh_A)
        var g_A: CPointer<BIGNUM> = dhGetG(dh_A)
        var q_A: CPointer<BIGNUM> = dhGetQ(dh_A)
        var pub_key_A: CPointer<BIGNUM>  = dhGetPubKey(dh_A)
        var pri_key_A: CPointer<BIGNUM>  = dhGetPrivKey(dh_A)

        var dh_other: DH = dhNew() //提供符合格式的素数p
        dhGenerateParameters(dh_other, 888, DH_GENERATOR_3)
        dhGenerateKey(dh_other)
        var g_other: CPointer<BIGNUM> = dhGetG(dh_other)

        var q_B: CPointer<BIGNUM> = CPointer<BIGNUM>()
        var dh_B: DH = dhNew()
        dnSetPQG(dh_B, p_A, q_B, g_other) 
        dhGenerateKey(dh_B)
        var p_B: CPointer<BIGNUM> = dhGetP(dh_B)
        var g_B: CPointer<BIGNUM> = dhGetG(dh_B)
        var q_B_get: CPointer<BIGNUM> = dhGetQ(dh_B)
        var pub_key_B: CPointer<BIGNUM>  = dhGetPubKey(dh_B)
        var pri_key_B: CPointer<BIGNUM>  = dhGetPrivKey(dh_B)

        var key_A: SHAREMALLOC = SHAREMALLOC(dh_A)
        var key_B: SHAREMALLOC = SHAREMALLOC(dh_B)
        var (len1, sharekey_A) = dhComputeKey(key_A, pub_key_B, dh_A)
        var (len2, sharekey_B) = dhComputeKey(key_B, pub_key_A, dh_B)
        @Expect((sharekey_A == sharekey_B), false)  

        var (len3, sharekey_C) = dhComputePaddeKey(key_A, pub_key_B, dh_A)
        var (len4, sharekey_D) = dhComputePaddeKey(key_B, pub_key_A, dh_B)
        @Expect((sharekey_C == sharekey_D), false)
    }

    // 验证: personA 使用dhComputeKey   personB 使用 dhComputeKey
    @TestCase
    public func dh_test_016():Unit{
        var dh_A: DH = dhNew()
        dhGenerateParameters(dh_A, 515, DH_GENERATOR_5)
        dhGenerateKey(dh_A)
        var p_A: CPointer<BIGNUM> = dhGetP(dh_A)
        var g_A: CPointer<BIGNUM> = dhGetG(dh_A)
        var q_A: CPointer<BIGNUM> = dhGetQ(dh_A)
        var pub_key_A: CPointer<BIGNUM>  = dhGetPubKey(dh_A)
        var pri_key_A: CPointer<BIGNUM>  = dhGetPrivKey(dh_A)

        var q_B: CPointer<BIGNUM> = CPointer<BIGNUM>()
        var dh_B: DH = dhNew()
        dnSetPQG(dh_B, p_A, q_B, g_A) 
        dhGenerateKey(dh_B)
        var p_B: CPointer<BIGNUM> = dhGetP(dh_B)
        var g_B: CPointer<BIGNUM> = dhGetG(dh_B)
        var q_B_get: CPointer<BIGNUM> = dhGetQ(dh_B)
        var pub_key_B: CPointer<BIGNUM>  = dhGetPubKey(dh_B)
        var pri_key_B: CPointer<BIGNUM>  = dhGetPrivKey(dh_B)
        var key_A: SHAREMALLOC = SHAREMALLOC(dh_A)
        var key_B: SHAREMALLOC = SHAREMALLOC(dh_B)

        var (len1, sharekey_A) = dhComputeKey(key_A, pub_key_B, dh_A)
        var (len2, sharekey_B) = dhComputePaddeKey(key_B, pub_key_A, dh_B)

        if (len1 == len2) { //因为一个去除前导0, 一个保留, 可能出现长度不同的情况
            @Expect(sharekey_A, sharekey_B)
        } else {
            var start = len2 - len1
            var tmp:Array<UInt8> = sharekey_B.slice(Int64(start), Int64(len2-1))
            @Expect(sharekey_A, tmp)
        }
    }
}