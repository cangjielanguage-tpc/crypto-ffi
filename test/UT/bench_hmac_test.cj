//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import hmaccj.*
from encoding import hex.*

@Test
public class SHABenchTest {
    var key: Array<UInt8> = "123456789".toUtf8Array()
    var data: Array<UInt8> = "zaqxswcde".toUtf8Array()

    var md5: Array<UInt8> = Array<UInt8>(16, item: 0)
    var sha1: Array<UInt8> = Array<UInt8>(20, item: 0)
    var sha224: Array<UInt8> = Array<UInt8>(28, item: 0)
    var sha256: Array<UInt8> = Array<UInt8>(32, item: 0)
    var sha384: Array<UInt8> = Array<UInt8>(48, item: 0)
    var sha512: Array<UInt8> = Array<UInt8>(64, item: 0)

    public override func beforeEach(): Unit {
       
    }

    public override func afterEach(): Unit {
       
    }

    @Bench[500000]
    @TestCase
	func testHMAC_MD5T500000(): Unit { 
        // md5
        hmac(AlgorithmType.Md5, key, data, md5)
    }

    @Bench[500000]
    @TestCase
	func testHMAC_SHA1T500000(): Unit { 
        // sha1
        hmac(AlgorithmType.Sha1, key, data, sha1)
    }

    @Bench[500000]
    @TestCase
	func testHMAC_SHA224T500000(): Unit { 
        // SHA224
        hmac(AlgorithmType.Sha224, key, data, sha224)
    }

    @Bench[500000]
    @TestCase
	func testHMAC_SHA256T500000(): Unit { 
        // SHA256
        hmac(AlgorithmType.Sha256, key, data, sha256)
    }

    @Bench[500000]
    @TestCase
	func testHMAC_SHA384T500000(): Unit { 
        // SHA384
        hmac(AlgorithmType.Sha384, key, data, sha384)
    }

    @Bench[500000]
    @TestCase
	func testHMAC_SHA512T500000(): Unit { 
        // SHA512
        hmac(AlgorithmType.Sha512, key, data, sha512)
    }
}