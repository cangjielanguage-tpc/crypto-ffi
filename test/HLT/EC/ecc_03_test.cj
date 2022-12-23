//3rd_party_lib:cryptocj/build/cryptocj
//data_file:ecc_test_007.txt

from std import unittest.*
from std import unittest.testmacro.*
from std import os.posix.*
from cryptocj import eccj.*
from encoding import hex.*
from std import fs.*
from cryptocj import bignumcj.*
from cryptocj import utils.*

/**
 * 验证 签名和验证
 * public func ecdsaSign(dgst: Array<UInt8>, sig: SIN_MALLOC, eckey: EC_KEY): SINSTR  使用提供的私钥进行签名
 * public func ecdsaVerify(dgst: Array<UInt8>, sig: SINSTR, eckey: EC_KEY): Int32  使用指定的公钥验证签名
 *
 **/
@Test
public class ECCTestC {
    var flag = false
    var path: String = getcwd()
    var input_string: Array<UInt8> = Array<UInt8>()

    var curvesIdArray:Array<CurvesId> = Array<CurvesId>([
        NID_secp112r1, NID_secp112r2, NID_secp128r1, NID_secp128r2, NID_secp160k1, NID_secp160r1, NID_secp160r2, NID_secp192k1, NID_secp224k1, NID_secp224r1, 
        NID_secp256k1, NID_secp384r1, NID_secp521r1, NID_X9_62_prime192v1, NID_X9_62_prime192v2, NID_X9_62_prime192v3, NID_X9_62_prime239v1, NID_X9_62_prime239v2, 
        NID_X9_62_prime239v3, NID_X9_62_prime256v1, NID_sect113r1, NID_sect113r2, NID_sect131r1, NID_sect131r2, NID_sect163k1, NID_sect163r1, NID_sect163r2, 
        NID_sect193r1, NID_sect193r2, NID_sect233k1, NID_sect233r1, NID_sect239k1, NID_sect283k1, NID_sect283r1, NID_sect409k1, NID_sect409r1, NID_sect571k1, 
        NID_sect571r1, NID_X9_62_c2pnb163v1, NID_X9_62_c2pnb163v2, NID_X9_62_c2pnb163v3, NID_X9_62_c2pnb176v1, NID_X9_62_c2tnb191v1, NID_X9_62_c2tnb191v2, 
        NID_X9_62_c2tnb191v3, NID_X9_62_c2pnb208w1, NID_X9_62_c2tnb239v1, NID_X9_62_c2tnb239v2, NID_X9_62_c2tnb239v3, NID_X9_62_c2pnb272w1, NID_X9_62_c2pnb304w1, 
        NID_X9_62_c2tnb359v1, NID_X9_62_c2pnb368w1, NID_X9_62_c2tnb431r1, NID_wap_wsg_idm_ecid_wtls1, NID_wap_wsg_idm_ecid_wtls3, NID_wap_wsg_idm_ecid_wtls4,
        NID_wap_wsg_idm_ecid_wtls5, NID_wap_wsg_idm_ecid_wtls6, NID_wap_wsg_idm_ecid_wtls7, NID_wap_wsg_idm_ecid_wtls8, NID_wap_wsg_idm_ecid_wtls9, 
        NID_wap_wsg_idm_ecid_wtls10, NID_wap_wsg_idm_ecid_wtls11, NID_wap_wsg_idm_ecid_wtls12, NID_brainpoolP160r1, NID_brainpoolP160t1, 
        NID_brainpoolP192r1, NID_brainpoolP192t1, NID_brainpoolP224r1, NID_brainpoolP224t1, NID_brainpoolP256r1, NID_brainpoolP256t1, NID_brainpoolP320r1, 
        NID_brainpoolP320t1, NID_brainpoolP384r1, NID_brainpoolP384t1, NID_brainpoolP512r1, NID_brainpoolP512t1, NID_ipsec3, NID_ipsec4
    ])

    @TestCase
    public func ecc_test_007():Unit{
        input_string = [49,50,51,52,53,54,55,56,57,48,49,50,51,52,23,54,55,56,57,48,78,89,90]

        var ecc_key:EC_KEY = ecKeyNew()
        var ecc_group:EC_GROUP = ecGroup()
        ecc_group = ecGroupNewByCurveName(NID_brainpoolP512t1)
        ecKeySetGroup(ecc_key, ecc_group)
        ecKeyGenerateKey(ecc_key)
        ecKeyCheckKey(ecc_key)
        var key_size = ecdsaSize(ecc_key)
        var ecc_pub:EC_POINT = ecKeyGet0PublicKey(ecc_key)
        var ecc_pri:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_key)

        var sign_buffer:SIN_MALLOC = SIN_MALLOC(key_size)
        try {
            // 签名
            var sign_result:SINSTR = ecdsaSign(input_string, sign_buffer, ecc_key)
            // 签名验证
            var verify_result:Int32 = ecdsaVerify(input_string, sign_result, ecc_key)
            ecKeyFree(ecc_key)
            @Expect(verify_result, 1)
        }catch(ex: CryptoException) {
            ecKeyFree(ecc_key)
            println(ex)
        }
    }
}