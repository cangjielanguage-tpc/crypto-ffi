//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*

from crypto4cj import rc2cj.*
from crypto4cj import utils.*
from encoding import base64.*
from encoding import hex.*
from std import collection.*
from std import math.*

@Test
public class RC2BenchTest {
    var keys: String = "123456789"
    var datas: String = "zaqxswcde"
    var insideData: Array<UInt8> = datas.toUtf8Array() 
    var encryptResult: Array<UInt8> = Array<UInt8>(8, item: 0)

    public override func beforeEach(): Unit {
        var rc2key = RC2KEY()
        rc2SetKey(rc2key, keys.toUtf8Array(), 0)
        rc2EcbEncrypt(insideData, encryptResult, rc2key, RC2_ENCRYPT)
    }

    public override func afterEach(): Unit {
       
    }

    @Bench[500000]
    @TestCase
	func testRC2DecryptT500000(): Unit { 
        var rc2key = RC2KEY()
        var decryptResult: Array<UInt8> = Array<UInt8>(8, item: 0)
        rc2SetKey(rc2key, keys.toUtf8Array(), 0)
        rc2EcbEncrypt(encryptResult, decryptResult, rc2key, RC2_DECRYPT)
    }
}