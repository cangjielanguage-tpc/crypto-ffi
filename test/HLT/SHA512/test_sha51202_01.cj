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
    public func test_sha51202_01():Unit{
        var sha512=SHA512CTX()
        var data="34fsdfsdf"
        var len=Int32(data.size)
        var up01=sha512Update(sha512,data)
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)//SHA512_DIGEST_LENGTH=64 
        var res_array=sha512Final(md,sha512)
        var res=toHexString(md)
        @Assert(res,"e81970b044d9f3b6260932848e447f89639bc8089e948684eb97bb72f2a4d8b298f3edb45270e211347b7a04f8b3d20c281e5cd6799987bdbf003c88e6c756cd")      
    }                   
}