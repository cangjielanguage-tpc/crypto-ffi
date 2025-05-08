//3rd_party_lib:crypto-ffi/build/crypto_ffi

import std.unittest.*
import std.unittest.testmacro.*

import crypto_ffi.rc2cj.*
import crypto_ffi.utils.*
import stdx.encoding.base64.*
import stdx.encoding.hex.*
import std.collection.*
import std.math.*

@Test
public class RC2BenchTest {
    var keys: String = "123456789"
    var datas: String = "zaqxswcde"
    var insideData: Array<UInt8> = datas.toArray() 
    var encryptResult: Array<UInt8> = Array<UInt8>(8, repeat: 0)

    public override func beforeEach(): Unit {
        var rc2key = RC2KEY()
        rc2SetKey(rc2key, keys.toArray(), 0)
        rc2EcbEncrypt(insideData, encryptResult, rc2key, RC2_ENCRYPT)
    }

    public override func afterEach(): Unit {
       
    }

    @Bench[500000]
    @TestCase
	func testRC2DecryptT500000(): Unit { 
        var rc2key = RC2KEY()
        var decryptResult: Array<UInt8> = Array<UInt8>(8, repeat: 0)
        rc2SetKey(rc2key, keys.toArray(), 0)
        rc2EcbEncrypt(encryptResult, decryptResult, rc2key, RC2_DECRYPT)
    }
}