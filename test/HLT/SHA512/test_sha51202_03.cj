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
    public func test_sha51202_03():Unit{
        var sha512=SHA512CTX()
        var data=""
        for (i in 0..1000){
            data+=i.toString()
        }
        var len=Int32(data.size)
        var up01=sha512Update(sha512,data)
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)//SHA512_DIGEST_LENGTH=64        
        var res_array=sha512Final(md,sha512)
        var res=toHexString(md)
        @Assert(res,"b8ee3a44a1f37c52ca35e3871349b75989d8ee26d39bd7d79218b591250d4003f8172e5f49eefc06a3e4789ab31584befa5e8caa5be8789dc13297b157fb4b46")      
    }                        
}