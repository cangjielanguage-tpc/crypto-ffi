//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from std import os.posix.*
from cryptocj import eccj.*
from encoding import hex.*
from std import fs.*
from cryptocj import utils.*
from cryptocj import bignumcj.*

/**
 * 验证 共享密钥
 * public func ecdhComputeKey(outlen: Int32, pub_key: EC_POINT, ecdh: EC_KEY): (Int32, Array<UInt8>)  获取共享密钥
 *
 **/
@Test
public class ECCTestE {
    var flag = false

    // 验证: 正常情况
    @TestCase
    public func ecc_test_013():Unit{
        // 生成A的key
        var ecc_key_a:EC_KEY = ecKeyNew()
        var ecc_group_a:EC_GROUP = ecGroup()
        ecc_group_a = ecGroupNewByCurveName(NID_sect283k1)
        ecKeySetGroup(ecc_key_a, ecc_group_a)
        ecKeyGenerateKey(ecc_key_a)
        ecKeyCheckKey(ecc_key_a)
        var key_size_a = ecdsaSize(ecc_key_a)
        var ecc_pub_a:EC_POINT = ecKeyGet0PublicKey(ecc_key_a)
        var ecc_pri_a:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_key_a)

        // 生成B的key
        var ecc_key_b:EC_KEY = ecKeyNew()
        var ecc_group_b:EC_GROUP = ecGroup()
        ecc_group_b = ecGroupNewByCurveName(NID_sect283k1)
        ecKeySetGroup(ecc_key_b, ecc_group_b)
        ecKeyGenerateKey(ecc_key_b)
        ecKeyCheckKey(ecc_key_b)
        var key_size_b = ecdsaSize(ecc_key_b)
        var ecc_pub_b:EC_POINT = ecKeyGet0PublicKey(ecc_key_b)
        var ecc_pri_b:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_key_b)

        var (len_a,sharekey_a)= ecdhComputeKey(128, ecc_pub_b, ecc_key_a)
        var (len_b,sharekey_b)= ecdhComputeKey(128, ecc_pub_a, ecc_key_b)

        if(len_a != len_b || sharekey_a != sharekey_b) {
            @Expect(false)
        } else {
            @Expect(true)
        }
    }

    // 验证: 两个key使用不同的曲线
    @TestCase
    public func ecc_test_014():Unit{
        // 生成A的key
        var ecc_key_a:EC_KEY = ecKeyNew()
        var ecc_group_a:EC_GROUP = ecGroup()
        ecc_group_a = ecGroupNewByCurveName(NID_wap_wsg_idm_ecid_wtls4)
        ecKeySetGroup(ecc_key_a, ecc_group_a)
        ecKeyGenerateKey(ecc_key_a)
        ecKeyCheckKey(ecc_key_a)
        var key_size_a = ecdsaSize(ecc_key_a)
        var ecc_pub_a:EC_POINT = ecKeyGet0PublicKey(ecc_key_a)
        var ecc_pri_a:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_key_a)

        // 生成B的key
        var ecc_key_b:EC_KEY = ecKeyNew()
        var ecc_group_b:EC_GROUP = ecGroup()
        ecc_group_b = ecGroupNewByCurveName(NID_sect283k1)
        ecKeySetGroup(ecc_key_b, ecc_group_b)
        ecKeyGenerateKey(ecc_key_b)
        ecKeyCheckKey(ecc_key_b)
        var key_size_b = ecdsaSize(ecc_key_b)
        var ecc_pub_b:EC_POINT = ecKeyGet0PublicKey(ecc_key_b)
        var ecc_pri_b:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_key_b)

        try {
            var (len_a,sharekey_a)= ecdhComputeKey(128, ecc_pub_b, ecc_key_a)
            var (len_b,sharekey_b)= ecdhComputeKey(128, ecc_pub_a, ecc_key_b)
        }catch(ex: CryptoException) {
            println(ex)
            flag = true
        }
        @Expect(flag)
        flag = false
    }

    // 验证: 不同位数
    @TestCase
    public func ecc_test_015():Unit{
        // 生成A的key
        var ecc_key_a:EC_KEY = ecKeyNew()
        var ecc_group_a:EC_GROUP = ecGroup()
        ecc_group_a = ecGroupNewByCurveName(NID_sect283k1)
        ecKeySetGroup(ecc_key_a, ecc_group_a)
        ecKeyGenerateKey(ecc_key_a)
        ecKeyCheckKey(ecc_key_a)
        var key_size_a = ecdsaSize(ecc_key_a)
        var ecc_pub_a:EC_POINT = ecKeyGet0PublicKey(ecc_key_a)
        var ecc_pri_a:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_key_a)

        // 生成B的key
        var ecc_key_b:EC_KEY = ecKeyNew()
        var ecc_group_b:EC_GROUP = ecGroup()
        ecc_group_b = ecGroupNewByCurveName(NID_sect283k1)
        ecKeySetGroup(ecc_key_b, ecc_group_b)
        ecKeyGenerateKey(ecc_key_b)
        ecKeyCheckKey(ecc_key_b)
        var key_size_b = ecdsaSize(ecc_key_b)
        var ecc_pub_b:EC_POINT = ecKeyGet0PublicKey(ecc_key_b)
        var ecc_pri_b:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_key_b)

        var (len_a,sharekey_a)= ecdhComputeKey(128, ecc_pub_b, ecc_key_a)
        var (len_b,sharekey_b)= ecdhComputeKey(256, ecc_pub_a, ecc_key_b)

        if(len_a != len_b || sharekey_a != sharekey_b) {
            @Expect(false)
        } else {
            @Expect(true)
        }
    }
}