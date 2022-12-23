//3rd_party_lib:cryptocj/build/cryptocj
//data_file:ecc_test_004_pub_01.pem
//data_file:ecc_test_004_pub_02.pem
//data_file:ecc_test_004_pub_03.txt
//data_file:ecc_test_005_pri_01.pem
//data_file:ecc_test_005_pri_01.pem
//data_file:ecc_test_005_pri_02.pem
//data_file:ecc_test_005_pri_03.txt
//data_file:ecc_test_006_para_01.pem
//data_file:ecc_test_006_para_02.pem
//data_file:ecc_test_006_para_03.txt

from std import unittest.*
from std import unittest.testmacro.*
from std import os.posix.*
from cryptocj import eccj.*
from encoding import hex.*
from std import fs.*
from cryptocj import bignumcj.*
from cryptocj import utils.*

/**
 * 验证 密钥文件读写
 * public func pemWriteEcPub(pub_key_fn: String, ecKey: EC_KEY): Unit  将 EC 公钥写入 pem 文件
 * public func pemWriteEcPri(pri_key_fn: String, ecKey: EC_KEY): Unit  将 EC 私钥写入 pem 文件
 * public func pemWriteEcPara(para_key_fn: String, ecGroup: EC_GROUP): Unit  将 EC 公密钥参数写入 pem 文件
 * public func pemReadEcPri(pri_key_fn: String): EC_KEY  从文件读取私钥
 * public func pemReadEcPub(pub_key_fn: String): EC_KEY  从文件读取公钥
 * public func pemReadEcPara(para_key_fn: String): EC_GROUP  从文件读取密钥参数
 *
 **/
@Test
public class ECCTestB {
    var flag = false
    var path: String = getcwd()

    // 验证: public func pemWriteEcPub(pub_key_fn: String, ecKey: EC_KEY): Unit  将 EC 公钥写入 pem 文件
    // 验证: public func pemReadEcPub(pub_key_fn: String): EC_KEY  从文件读取公钥
    // 验证: 1.正常路径  2.空key  3. 非.pem后缀文件路径 4.空路径
    @TestCase
    public func ecc_test_004():Unit{
        var path_pub_01 = "${path}/ecc_test_004_pub_01.pem"
        var path_pub_02 = "${path}/ecc_test_004_pub_02.pem"
        var path_pub_03 = "${path}/ecc_test_004_pub_03.txt"
        var path_pub_04 = ""

        var ecc_key:EC_KEY = ecKeyNew()
        ecc_key = ecKeyNewByCurveName(NID_wap_wsg_idm_ecid_wtls8)
        ecKeyGenerateKey(ecc_key)
        ecKeyCheckKey(ecc_key)
        var ecc_pub:EC_POINT = ecKeyGet0PublicKey(ecc_key)
        var ecc_pri:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_key)

        // 正常路径写入和读取
        pemWriteEcPub(path_pub_01, ecc_key)
        var ecc_get_key: EC_KEY = pemReadEcPub(path_pub_01)
        var ecc_get_pub: EC_POINT = ecKeyGet0PublicKey(ecc_get_key)
        ecKeyCheckKey(ecc_get_key)
        //@Expect(ecc_get_pub.getEcPoint(), ecc_pub.getEcPoint()) //不能用值比较,这个对应c的结构体,打印值可能是内存地址的信息

        // 空key的写入-直接coredump
        var ecc_key_null:EC_KEY = ecKeyNew()
        ecc_key_null = ecKeyNewByCurveName(NID_wap_wsg_idm_ecid_wtls8)
        //pemWriteEcPub(path_pub_02, ecc_key_null)

        // 非.pem后缀文件路径写入和读取
        try {
            pemWriteEcPub(path_pub_03, ecc_key)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        try {
            var ecc_get_key_03: EC_KEY = pemReadEcPub(path_pub_03)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        // 空路径写入和读取
        try {
            pemWriteEcPub(path_pub_04, ecc_key)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        try {
            var ecc_get_key_04: EC_KEY = pemReadEcPub(path_pub_04)
            ecKeyCheckKey(ecc_get_key_04)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false
    }

    // 验证: public func pemWriteEcPri(pri_key_fn: String, ecKey: EC_KEY): Unit  将 EC 私钥写入 pem 文件
    // 验证: public func pemReadEcPri(pri_key_fn: String): EC_KEY  从文件读取私钥
    // 验证: 1.正常路径  2.空key  3. 非.pem后缀文件路径 4.空路径
    @TestCase
    public func ecc_test_005():Unit{
        var path_pri_01 = "${path}/ecc_test_005_pri_01.pem"
        var path_pri_02 = "${path}/ecc_test_005_pri_02.pem"
        var path_pri_03 = "${path}/ecc_test_005_pri_03.txt"
        var path_pri_04 = ""

        var ecc_key:EC_KEY = ecKeyNew()
        ecc_key = ecKeyNewByCurveName(NID_wap_wsg_idm_ecid_wtls8)
        ecKeyGenerateKey(ecc_key)
        ecKeyCheckKey(ecc_key)
        var ecc_pub:EC_POINT = ecKeyGet0PublicKey(ecc_key)
        var ecc_pri:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_key)

        // 正常路径写入和读取
        pemWriteEcPri(path_pri_01, ecc_key)
        var ecc_get_key: EC_KEY = pemReadEcPri(path_pri_01)
        var ecc_get_pri: CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_get_key)
        ecKeyCheckKey(ecc_get_key)
        @Expect(bnCmp(ecc_pri, ecc_get_pri), 0)

        // 空key的写入
        var ecc_key_null:EC_KEY = ecKeyNew()
        ecc_key_null = ecKeyNewByCurveName(NID_wap_wsg_idm_ecid_wtls8)
        try {
            pemWriteEcPri(path_pri_02, ecc_key_null)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        // 非.pem后缀文件路径写入和读取
        try {
            pemWriteEcPri(path_pri_03, ecc_key)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        try {
            var ecc_get_key_03: EC_KEY = pemReadEcPri(path_pri_03)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        // 空路径写入和读取
        try {
            pemWriteEcPri(path_pri_04, ecc_key)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        try {
            var ecc_get_key_04: EC_KEY = pemReadEcPri(path_pri_04)
            ecKeyCheckKey(ecc_get_key_04)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false
    }

    // 验证: public func pemWriteEcPara(para_key_fn: String, ecGroup: EC_GROUP): Unit  将 EC 公密钥参数写入 pem 文件
    // 验证: public func pemReadEcPara(para_key_fn: String): EC_GROUP  从文件读取密钥参数
    // 验证: 1.正常路径  2.空key  3. 非.pem后缀文件路径 4.空路径
    @TestCase
    public func ecc_test_006():Unit{
        var path_para_01 = "${path}/ecc_test_006_para_01.pem"
        var path_para_02 = "${path}/ecc_test_006_para_02.pem"
        var path_para_03 = "${path}/ecc_test_006_para_03.txt"
        var path_para_04 = ""

        var ecc_key:EC_KEY = ecKeyNew()
        var ecc_group:EC_GROUP = ecGroup()
        ecc_group = ecGroupNewByCurveName(NID_secp112r1)
        ecKeySetGroup(ecc_key, ecc_group)
        ecParamstersPrint(ecc_key)

        ecKeyGenerateKey(ecc_key)
        ecKeyCheckKey(ecc_key)
        var ecc_pub:EC_POINT = ecKeyGet0PublicKey(ecc_key)
        var ecc_pri:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_key)
        ecKeyPrint(ecc_key)

        // 正常路径写入-读取后生成的key 和之前的是不同的
        pemWriteEcPara(path_para_01, ecc_group)
        var ecc_get_group: EC_GROUP = pemReadEcPara(path_para_01)
        var ecc_get_key:EC_KEY = ecKeyNew()
        ecKeySetGroup(ecc_get_key, ecc_group)
        ecKeyGenerateKey(ecc_get_key)
        ecKeyCheckKey(ecc_get_key)
        var ecc_get_pri:CPointer<BIGNUM> = ecKeyGet0PrivateKey(ecc_get_key)
        @Expect(bnCmp(ecc_pri, ecc_get_pri) != 0)

        // 空group的写入-直接coredump
        var ecc_key_null:EC_KEY = ecKeyNew()
        var ecc_group_null:EC_GROUP = ecGroup()
        try {
            pemWriteEcPara(path_para_02, ecc_group_null)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        // 非.pem后缀文件路径写入和读取
        try {
            pemWriteEcPara(path_para_03, ecc_group)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        try {
            var ecc_get_group_03: EC_GROUP = pemReadEcPara(path_para_03) //???读取没有对后缀名进行判断
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        // 空路径写入和读取
        try {
            pemWriteEcPara(path_para_04, ecc_group)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false

        try {
            var ecc_get_group_04: EC_GROUP = pemReadEcPara(path_para_03)
        }catch(e: CryptoException) {
            println(e)
            flag = true
        }
        @Expect(flag)
        flag = false
    }
}