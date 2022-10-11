//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from encoding import hex.*
from std import unittest.testmacro.*
from cryptocj import sha512cj.*
from cryptocj import utils.*

@Test
public class TestAes{
//******************public func aesSetDecryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Int32*******************     
    @TestCase
    public func test_sha51202_04():Unit{
        var sha512=SHA512CTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        sha512Update(sha512,data)
        sha512Update(sha512,data)          
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)//SHA512_DIGEST_LENGTH=64        
        var res_array=sha512Final(md,sha512)
        var res=toHexString(md)
        @Assert(res,"6cee8fdb25f4578e0af8cc23a8021d235df61c06548f4318ad87ae0a17197ffca4e914b38c8c36316eb8bc82f51807aa01268839dc32e539f5bd576cd46dfc2c")      
    }                        
}