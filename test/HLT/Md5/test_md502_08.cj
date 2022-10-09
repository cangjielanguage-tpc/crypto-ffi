//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import md5cj.*
from cryptocj import utils.*

@Test
public class TestAes{
//******************public func aesSetDecryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Int32*******************     
    //data 为空字符串
    @TestCase
    public func test_md5_mutil_01():Unit{
        var md501=MD5CTX()
        var data=""
        var up01=md5Update(md501,data) 
        var md=Array<UInt8>(16,item:15)
        var res_array=md5Final(md,md501)
        var res=md5HexToString(md)
        @Assert(res,"d41d8cd98f00b204e9800998ecf8427e")     

    }                        
}