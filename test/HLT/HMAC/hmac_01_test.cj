//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import hmaccj.*
from encoding import hex.*

/**
 * 验证 hmac加密
 * public func hmacInit(key: Array<UInt8>, algorithm: AlgorithmType): Unit 加密相关数据初始化
 * public func hmacUpdate(data: Array<UInt8>): Unit 传入要加密的数据,可以多次累加
 * public func hmacFinal(md: Array<UInt8>): Unit 获取加密后的数据
 * public func hmac(algorithm: AlgorithmType, key: Array<UInt8>, data: Array<UInt8>, md: Array<UInt8>): 相当于三个方法的整合
 **/
@Test
public class HMACTestA {
    // 验证: 比较hmac加密和直接加密的结果
    @TestCase
    public func hmac_test_001():Unit{
        var key_01: Array<UInt8> = "test1234".toUtf8Array()
        var data_01: Array<UInt8> = "0123456789ABCDEF".toUtf8Array()
        var hmac_data: Array<UInt8> = Array<UInt8>()

        var hmac_md5_01 = hmacFunc(AlgorithmType.Md5, key_01, data_01, AlgorithmType.Md5.getBits())
        hmac_data = Array<UInt8>(Int64(AlgorithmType.Md5.getBits()), item:0)
        hmac(AlgorithmType.Md5, key_01, data_01, hmac_data)
        var hmac_md5_02 = toHexString(hmac_data)
        @Expect(hmac_md5_01, hmac_md5_02)

        var hmac_sha1_01 = hmacFunc(AlgorithmType.Sha1, key_01, data_01, AlgorithmType.Sha1.getBits())
        hmac_data = Array<UInt8>(Int64(AlgorithmType.Sha1.getBits()), item:0)
        hmac(AlgorithmType.Sha1, key_01, data_01, hmac_data)
        var hmac_sha1_02 = toHexString(hmac_data)
        @Expect(hmac_sha1_01, hmac_sha1_02)

        var hmac_sha224_01 = hmacFunc(AlgorithmType.Sha224, key_01, data_01, AlgorithmType.Sha224.getBits())
        hmac_data = Array<UInt8>(Int64(AlgorithmType.Sha224.getBits()), item:0)
        hmac(AlgorithmType.Sha224, key_01, data_01, hmac_data)
        var hmac_sha224_02 = toHexString(hmac_data)
        @Expect(hmac_sha224_01, hmac_sha224_02)

        var hmac_sha256_01 = hmacFunc(AlgorithmType.Sha256, key_01, data_01, AlgorithmType.Sha256.getBits())
        hmac_data = Array<UInt8>(Int64(AlgorithmType.Sha256.getBits()), item:0)
        hmac(AlgorithmType.Sha256, key_01, data_01, hmac_data)
        var hmac_sha256_02 = toHexString(hmac_data)
        @Expect(hmac_sha256_01, hmac_sha256_02)

        var hmac_sha384_01 = hmacFunc(AlgorithmType.Sha384, key_01, data_01, AlgorithmType.Sha384.getBits())
        hmac_data = Array<UInt8>(Int64(AlgorithmType.Sha384.getBits()), item:0)
        hmac(AlgorithmType.Sha384, key_01, data_01, hmac_data)
        var hmac_sha384_02 = toHexString(hmac_data)
        @Expect(hmac_sha384_01, hmac_sha384_02)

        var hmac_sha512_01 = hmacFunc(AlgorithmType.Sha512, key_01, data_01, AlgorithmType.Sha512.getBits())
        hmac_data = Array<UInt8>(Int64(AlgorithmType.Sha512.getBits()), item:0)
        hmac(AlgorithmType.Sha512, key_01, data_01, hmac_data)
        var hmac_sha512_02 = toHexString(hmac_data)
        @Expect(hmac_sha512_01, hmac_sha512_02)
    }

    func hmacFunc(algorithm: AlgorithmType, key: Array<UInt8>, data: Array<UInt8>, len: Int32): String {
        var md: Array<UInt8> = Array<UInt8>(Int64(len), item: 0)
        let hmac = HMACCJ()
        hmac.hmacInit(key, algorithm)
        hmac.hmacUpdate(data)
        hmac.hmacFinal(md)
        return toHexString(md)
    }

    // 验证: 异常验证
    @TestCase
    public func hmac_test_002():Unit{
        var key_01: Array<UInt8> = "test1234".toUtf8Array()
        var key_02: Array<UInt8> = "".toUtf8Array()
        var data_01: Array<UInt8> = "0123456789ABCDEF".toUtf8Array()
        var data_02: Array<UInt8> = "".toUtf8Array()
        var hmac_data_01: Array<UInt8> = Array<UInt8>(Int64(AlgorithmType.Md5.getBits()),item:0) 
        var hmac_data_02: Array<UInt8> = Array<UInt8>(Int64(0),item:0) DSAFHGJ
        var flag = false
        var hmac_bean = HMACCJ()
        // hmacInit(key: Array<UInt8>, algorithm: AlgorithmType) key为空   
        try {
            hmac_bean.hmacInit(key_02, AlgorithmType.Md5)
        } catch(ex: Exception) {
            println("hmacInit 方法报错：${ex}")
            flag = true
        }
        @Expect(flag)
        flag = false
        
        // hmacUpdate(data: Array<UInt8>) data为空
        try {
            hmac_bean.hmacInit(key_01, AlgorithmType.Md5)
            hmac_bean.hmacUpdate(data_02) 
        } catch(ex: Exception) {
            println("hmacUpdate 方法报错：${ex}")
            flag = true
        }
        @Expect(flag)
        flag = false

        // hmacFinal(md: Array<UInt8>) md为空
        try {
            hmac_bean.hmacInit(key_01, AlgorithmType.Md5)
            hmac_bean.hmacUpdate(data_01) 
            hmac_bean.hmacFinal(hmac_data_02)
        } catch(ex: Exception) {
            println("hmacFinal 方法报错：${ex}")
            flag = true
        }
        @Expect(flag)
        flag = false


        try {
            hmac(AlgorithmType.Md5, key_02, data_01, hmac_data_01)
        } catch(ex: Exception) {
            println("hmac1 方法报错：${ex}")
            flag = true
        }
        @Expect(flag)
        flag = false

        try {
            hmac(AlgorithmType.Md5, key_01, data_02, hmac_data_01)
        } catch(ex: Exception) {
            println("hmac2 方法报错：${ex}")
            flag = true
        }
        @Expect(flag)
        flag = false

        try {
            hmac(AlgorithmType.Md5, key_01, data_01, hmac_data_02)
        } catch(ex: Exception) {
            println("hmac3 方法报错：${ex}")
            flag = true
        }
        @Expect(flag)
        flag = false
    }
}