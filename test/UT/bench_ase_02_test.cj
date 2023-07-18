//3rd_party_lib:crypto4cj/build/crypto4cj

package test

from std import unittest.*
from std import unittest.testmacro.*

from crypto4cj import aescj.*
from crypto4cj import utils.*
from encoding import base64.*
from std import collection.*
from std import unicode.*

@Test
public class AESBenchTest {
    var keys: Array<UInt8> = "1234567812345678".toUtf8Array()
    var inside: Array<UInt8> = "qwerasdfqwerasdf".toUtf8Array()
    var ivec: Array<UInt8> = "1234567812345678".toUtf8Array()
    
    var encodeResult: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
    var keyEncrypt = AESKEY()
    
    public override func beforeEach(): Unit {
        aesSetEncryptKey(keys, 128, keyEncrypt)
        aesCbcEncrypt(inside, encodeResult, keyEncrypt, ivec, AES_ENCRYPT)
    }

    public override func afterEach(): Unit {
        
    }

    @Bench[500000]
    @TestCase
	func testAESDecodeT500000(): Unit { 
        var keyDeCrypt = AESKEY()
        var decodeResult: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
        aesSetDecryptKey(keys, 128, keyDeCrypt)
        ivec = "1234567812345678".toUtf8Array()
        aesCbcEncrypt(encodeResult, decodeResult, keyDeCrypt, ivec, AES_DECRYPT)
    }
}