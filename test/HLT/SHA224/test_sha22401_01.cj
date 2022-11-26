//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from encoding import hex.*
from std import unittest.testmacro.*
from cryptocj import sha224cj.*
from cryptocj import utils.*

@Test
public class TestSHA22401{
    //正常加密
    @TestCase
    public func test_sha22401_01():Unit{
        var data="34fsdfsdf"
        var md=Array<UInt8>(SHA224_DIGEST_LENGTH,item:15)        
        var res_array=sha224(data.toUtf8Array(),md)
        var res=toHexString(md)
        @Assert(res,"2611a5a1ca95ea1c4cfbfe82c5c8b3a0eb18521e842a1cf68f85f20f")      
    }
    //加密内容为空
    @TestCase
    public func test_sha22401_02():Unit{
        var data=""
        var len=Int32(data.size)
        var md=Array<UInt8>(SHA224_DIGEST_LENGTH,item:15)
        var flag=1
        try{
            var res_array=sha224(data.toUtf8Array(),md)
        }catch(e:Exception){
            if(e.toString().contains("The data cannot be empty")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //加密超长字符串
    @TestCase
    public func test_sha22401_03():Unit{
        var data=""
        for (i in 0..1000){
            data+=i.toString()
        }
        var md=Array<UInt8>(SHA224_DIGEST_LENGTH,item:15)
        var res_array=sha224(data.toUtf8Array(),md)
        var res=toHexString(md)
        @Assert(res,"79144ef92ed0ef3b49390b26ced639b890ab42cff0d049647bfe8c49")
    }
    //加密字符串有特殊字符
    @TestCase
    public func test_sha22401_04():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(SHA224_DIGEST_LENGTH,item:15)        
        var res_array=sha224(data.toUtf8Array(),md)
        var res=toHexString(md)
        @Assert(res,"02810e6afdf8aeaa07dbff804d71e268e5126994611d322c95e628ed")
    }
    //md.size<28
    @TestCase
    public func test_sha22401_05():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(0,item:15)
        var flag=1
        try{
            var res_array=sha224(data.toUtf8Array(),md)
        }catch(e:Exception){
            if(e.toString().contains("The length of md should be 28")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //md.size>28
    @TestCase
    public func test_sha22401_06():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(29,item:15)
        var flag=1
        try{
            var res_array=sha224(data.toUtf8Array(),md)
        }catch(e:Exception){
            if(e.toString().contains("The length of md should be 28")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
}