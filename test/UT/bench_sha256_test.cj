//3rd_party_lib:crypto-ffi/build/crypto_ffi

import std.unittest.*
import std.unittest.testmacro.*
import crypto_ffi.sha256cj.*
import stdx.encoding.hex.*

@Test
public class SHABenchTest {
    var md: Array<UInt8> = Array<UInt8>(SHA256_DIGEST_LENGTH, repeat: 0)
    var str: Array<UInt8> = "zaqxswcde".toArray()
    var result: String = ""

    public override func beforeEach(): Unit {
        
    }

    public override func afterEach(): Unit {
        result = toHexString(md)
        println(result)
    }

    @Bench[500000]
    @TestCase
	func testSHA256T500000(): Unit { 
        sha256(str, md)
    }
}