//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import aescj.*
from cryptocj import utils.*

@Test
public class TestAes{
//******************public func aesSetDecryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Int32*******************     
    //usekey.size!=16/24/32  
    @TestCase
    public func test_aesSetDecryptKey_04():Unit{ 
        var aes:AESKEY=AESKEY()
        var items=Array<(UInt8,Int32)>([(17,128),(25,192),(33,256)])
        for (item in items){
            var userKey=Array<UInt8>(Int64(item[0]),item:0)
            @Assert(aesSetDecryptKey(userKey,item[1],aes),Int32(0))
        }            
    }       
}