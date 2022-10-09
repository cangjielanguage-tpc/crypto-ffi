//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import aescj.*
from cryptocj import utils.*

@Test
public class TestAes{
//******************public func aesSetDecryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Int32*******************     
    //bit!=128/192/256
    @TestCase
    public func test_aesSetDecryptKey_04():Unit{ 
        var aes:AESKEY=AESKEY()
        var items=Array<(UInt8,Int32)>([(16,127),(24,191),(32,255)])
        for (item in items){
            var userKey=Array<UInt8>(Int64(item[0]),item:0)
            @Assert(aesSetDecryptKey(userKey,item[1],aes),Int32(-2))
        }            
    }       
                    
}