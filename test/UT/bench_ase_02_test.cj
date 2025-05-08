//3rd_party_lib:crypto-ffi/build/crypto_ffi

package test

import std.unittest.*
import std.unittest.testmacro.*

import crypto_ffi.aescj.*
import crypto_ffi.utils.*
import stdx.encoding.base64.*
import std.collection.*
import std.unicode.*

@Test
public class AESBenchTest {
    var keys: Array<UInt8> = "1234567812345678".toArray()
    var inside: Array<UInt8> = "qwerasdfqwerasdf".toArray()
    var ivec: Array<UInt8> = "1234567812345678".toArray()
    
    var encodeResult: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), repeat: 0)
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
        var decodeResult: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), repeat: 0)
        aesSetDecryptKey(keys, 128, keyDeCrypt)
        ivec = "1234567812345678".toArray()
        aesCbcEncrypt(encodeResult, decodeResult, keyDeCrypt, ivec, AES_DECRYPT)
    }
}