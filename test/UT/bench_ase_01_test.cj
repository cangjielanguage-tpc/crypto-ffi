//3rd_party_lib:cryptocj/build/cryptocj

package test

from std import unittest.*
from std import unittest.testmacro.*

from cryptocj import aescj.*
from cryptocj import utils.*
from encoding import base64.*
from std import collection.*
from std import unicode.*

@Test
public class AESBenchTest {
    var keys: Array<UInt8> = "1234567812345678".toUtf8Array()
    var inside: Array<UInt8> = "qwerasdfqwerasdf".toUtf8Array()
    var ivec: Array<UInt8> = "1234567812345678".toUtf8Array()
    
    
        
    public override func beforeEach(): Unit {
      
    }

    public override func afterEach(): Unit {
        
    }

    @Bench[500000]
    @TestCase
	func testAESEncodeT500000(): Unit { 
        var encodeResult: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
        var key = AESKEY()
        aesSetEncryptKey(keys, 128, key)
        ivec = "1234567812345678".toUtf8Array()
        aesCbcEncrypt(inside, encodeResult, key, ivec, AES_ENCRYPT)
    }
}