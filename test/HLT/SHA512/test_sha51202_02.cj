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
    public func test_sha51202_02():Unit{
        var sha512=SHA512CTX()
        var data=""
        var len=Int32(data.size)
        var up01=sha512Update(sha512,data)
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)//SHA512_DIGEST_LENGTH=64        
        var res_array=sha512Final(md,sha512)
        var res=toHexString(md)
        @Assert(res,"cf83e1357eefb8bdf1542850d66d8007d620e4050b5715dc83f4a921d36ce9ce47d0d13c5d85f2b0ff8318d2877eec2f63b931bd47417a81a538327af927da3e")     

    }                        
}