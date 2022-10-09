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
        var up01=sha512Update(sha512,data)        
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)//SHA512_DIGEST_LENGTH=64        
        var res_array=sha512Final(md,sha512)
        var res=toHexString(md)
        @Assert(res,"9ae6e059a25ab87db85be82b5dc982681832afcfde4df278fc035c168ef624452d29e39eb1ad01d07f2abf2b55d4b241222a42b037c211a654da55e0da0c5d2b")      
    }                        
}