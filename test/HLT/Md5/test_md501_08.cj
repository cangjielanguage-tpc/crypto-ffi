//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import md5cj.*
from cryptocj import utils.*

@Test
public class TestAes{
//******************public func aesSetDecryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Int32*******************     
    //data 为空字符串，生成默认32位字符串
    @TestCase
    public func test_md5_mutil_01():Unit{
        var data=""
        var md=Array<UInt8>(16,item:15)
        var res_array=md5(data,md)
        var res=md5HexToString(md)
        @Assert(res,"d41d8cd98f00b204e9800998ecf8427e")     

    }                        
}