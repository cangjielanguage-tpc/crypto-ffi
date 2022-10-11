//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import md5cj.*
from cryptocj import utils.*

@Test
public class TestAes{
//******************public func aesSetDecryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Int32*******************     
    //md.size<16 && data 为普通字符串，生成默认32位字符串
    @TestCase
    public func test_md5_mutil_01():Unit{
        var md501=MD5CTX()
        var data="34fsdfsdf"
        var up01=md5Update(md501,data)  
        var md=Array<UInt8>(15,item:15)        
        var flag=1
        try{
            var res_array=md5Final(md,md501)
        }catch(e:CryptoException){
            if(e.toString().contains("The length of md is greater than or equal to 16."))
            {
                flag=0
            }
        }
        @Assert(flag,0) 
    }                        
}