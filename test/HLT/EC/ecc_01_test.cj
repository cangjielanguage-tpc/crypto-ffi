//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from std import os.posix.*
from cryptocj import eccj.*
from encoding import hex.*
from std import fs.*
from cryptocj import bignumcj.*
from cryptocj import utils.*

/**
 * 验证 生成密钥和获取密钥信息
 * public func ecKeyNew(): EC_KEY   创建 ECC 密钥结构
 * public func ecGroup(): EC_GROUP    创建 ECC 密钥参数结构
 * public func ecPoint(group: EC_GROUP): EC_POINT   创建 ECC 公钥结构
 * public func ecKeySetGroup(key: EC_KEY, group: EC_GROUP): Unit    设置密钥参数
 * public func ecKeyGetGroup(key: EC_KEY): EC_GROUP    获取密钥参数
 * public func ecKeyGenerateKey(key: EC_KEY): Unit    根据密钥参数生成公私钥
 * public func ecKeyCheckKey(key: EC_KEY): Unit    检查密钥
 * public func ececcSize(eckey: EC_KEY): Int32   返回签名的最大长度
 * public func ecKeyGet0PublicKey(key: EC_KEY): EC_POINT   获取 EC 公钥
 * public func ecKeyGet0PrivateKey(key: EC_KEY): CPointer<BIGNUM>   获取 EC 私钥
 * public func ecKeyFree(key: EC_KEY): Unit    释放 EC_KEY 结构
 *
 **/
@Test
public class ECCTestA {
    var flag = false

    var curvesIdArray:Array<CurvesId> = Array<CurvesId>([
        NID_secp112r1, NID_secp112r2, NID_secp128r1, NID_secp128r2, NID_secp160k1, NID_secp160r1, NID_secp160r2, NID_secp192k1, NID_secp224k1, NID_secp224r1, 
        NID_secp256k1, NID_secp384r1, NID_secp521r1, NID_X9_62_prime192v1, NID_X9_62_prime192v2, NID_X9_62_prime192v3, NID_X9_62_prime239v1, NID_X9_62_prime239v2, 
        NID_X9_62_prime239v3, NID_X9_62_prime256v1, NID_sect113r1, NID_sect113r2, NID_sect131r1, NID_sect131r2, NID_sect163k1, NID_sect163r1, NID_sect163r2, 
        NID_sect193r1, NID_sect193r2, NID_sect233k1, NID_sect233r1, NID_sect239k1, NID_sect283k1, NID_sect283r1, NID_sect409k1, NID_sect409r1, NID_sect571k1, 
        NID_sect571r1, NID_X9_62_c2pnb163v1, NID_X9_62_c2pnb163v2, NID_X9_62_c2pnb163v3, NID_X9_62_c2pnb176v1, NID_X9_62_c2tnb191v1, NID_X9_62_c2tnb191v2, 
        NID_X9_62_c2tnb191v3, NID_X9_62_c2pnb208w1, NID_X9_62_c2tnb239v1, NID_X9_62_c2tnb239v2, NID_X9_62_c2tnb239v3, NID_X9_62_c2pnb272w1, NID_X9_62_c2pnb304w1, 
        NID_X9_62_c2tnb359v1, NID_X9_62_c2pnb368w1, NID_X9_62_c2tnb431r1, NID_wap_wsg_idm_ecid_wtls1, NID_wap_wsg_idm_ecid_wtls3, NID_wap_wsg_idm_ecid_wtls4,
        NID_wap_wsg_idm_ecid_wtls5, NID_wap_wsg_idm_ecid_wtls6, NID_wap_wsg_idm_ecid_wtls7, NID_wap_wsg_idm_ecid_wtls8, NID_wap_wsg_idm_ecid_wtls9, 
        NID_wap_wsg_idm_ecid_wtls10, NID_wap_wsg_idm_ecid_wtls11, NID_wap_wsg_idm_ecid_wtls12, NID_ipsec3, NID_ipsec4, NID_brainpoolP160r1, NID_brainpoolP160t1, 
        NID_brainpoolP192r1, NID_brainpoolP192t1, NID_brainpoolP224r1, NID_brainpoolP224t1, NID_brainpoolP256r1, NID_brainpoolP256t1, NID_brainpoolP320r1, 
        NID_brainpoolP320t1, NID_brainpoolP384r1, NID_brainpoolP384t1, NID_brainpoolP512r1, NID_brainpoolP512t1
    ])

    // 验证: 正常情况
    @TestCase
    public func ecc_test_001():Unit{
        var ecc_key_01:EC_KEY = ecKeyNew()
        var ecc_group_01:EC_GROUP = ecGroup()
        ecc_group_01 = ecGroupNewByCurveName(NID_secp112r1)
        ecKeySetGroup(ecc_key_01, ecc_group_01)
        var ecc_get_group_01:EC_GROUP = ecKeyGetGroup(ecc_key_01) 
        ecKeyGenerateKey(ecc_key_01)
        ecKeyCheckKey(ecc_key_01)
        var ecc_point_01:EC_POINT = ecPoint(ecc_group_01)
        var key_size_01:Int32 = ecdsaSize(ecc_key_01)
        var ecc_pub_01:EC_POINT = ecKeyGet0PublicKey(ecc_key_01)
        var ecc_pri_01:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_key_01)
        ecKeyFree(ecc_key_01)
        var resultBool:Bool = false
        for (i in 0..curvesIdArray.size) {
            resultBool = loop_curvesId_for_group(curvesIdArray[i])
            println(i)
            @Expect(resultBool)
        }
    }

    // 验证: EC_GROUP为空  EC_KEY为空
    @TestCase
    public func ecc_test_002():Unit{
        var ecc_key_01:EC_KEY = ecKeyNew()
        var ecc_group_01:EC_GROUP = ecGroup()
        ecKeySetGroup(ecc_key_01, ecc_group_01)
        try {
            ecKeyGenerateKey(ecc_key_01)
        } catch (ex: Exception) {
            println(ex)
            flag = true   
        }
        @Expect(flag)
        flag = false

        var ecc_key_02:EC_KEY = ecKeyNew()
        var ecc_group_02:EC_GROUP = ecGroup()
        ecc_group_02 = ecGroupNewByCurveName(NID_X9_62_c2tnb191v3)
        try {
            ecKeyGenerateKey(ecc_key_02)
        } catch (ex: Exception) {
            println(ex)
            flag = true   
        }
        @Expect(flag)
        flag = false
    }

    // 验证: 使用椭圆曲线直接创建 EC_KEY
    @TestCase
    public func ecc_test_003():Unit{
        var ecc_key_01:EC_KEY = ecKeyNew()
        ecc_key_01 = ecKeyNewByCurveName(NID_wap_wsg_idm_ecid_wtls8)
        ecKeyGenerateKey(ecc_key_01)
        ecKeyCheckKey(ecc_key_01)
        var key_size_01:Int32 = ecdsaSize(ecc_key_01)
        var ecc_pub_01:EC_POINT = ecKeyGet0PublicKey(ecc_key_01)
        var ecc_pri_01:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_key_01)
        ecKeyFree(ecc_key_01)
        var resultBool:Bool = false
        for (i in 0..curvesIdArray.size) {
            resultBool = loop_curvesId_for_key(curvesIdArray[i])
            println(i)
            @Expect(resultBool)
        }
    }

    // 验证: 根据椭圆曲线 id 值创建 EC 密钥参数结构,循环每个id
    func loop_curvesId_for_group (id: CurvesId): Bool {
        var ecc_key:EC_KEY = ecKeyNew()
        var ecc_group:EC_GROUP = ecGroup()

        try {
            ecc_group = ecGroupNewByCurveName(id)
            ecKeySetGroup(ecc_key, ecc_group)
            var ecc_get_group:EC_GROUP = ecKeyGetGroup(ecc_key) 
            ecKeyGenerateKey(ecc_key)
            ecKeyCheckKey(ecc_key)
            var ecc_point:EC_POINT = ecPoint(ecc_group)
            var key_size:Int32 = ecdsaSize(ecc_key)
            var ecc_pub:EC_POINT = ecKeyGet0PublicKey(ecc_key)
            var ecc_pri:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_key)
            ecKeyFree(ecc_key)
            return true
        }catch(ex: CryptoException) {
            ecKeyFree(ecc_key)
            println("loop_curvesId_for_group:${ex}")
            return false
        }
    }

    // 验证: 使用椭圆曲线直接创建 EC_KEY,循环每个id
    func loop_curvesId_for_key (id: CurvesId) {
        var ecc_key:EC_KEY = ecKeyNew()

        try {
            ecc_key = ecKeyNewByCurveName(id)
            ecKeyGenerateKey(ecc_key)
            ecKeyCheckKey(ecc_key)
            var key_size:Int32 = ecdsaSize(ecc_key)
            var ecc_pub:EC_POINT = ecKeyGet0PublicKey(ecc_key)
            var ecc_pri:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_key)
            ecKeyFree(ecc_key)
            return true
        }catch(ex: CryptoException) {
            ecKeyFree(ecc_key)
            println("loop_curvesId_for_key:${ex}")
            return false
        }
    }
}