//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import sha256cj.*
from encoding import hex.*

@Test
public class SHABenchTest {
    var md: Array<UInt8> = Array<UInt8>(SHA256_DIGEST_LENGTH, item: 0)
    var str: Array<UInt8> = "zaqxswcde".toUtf8Array()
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