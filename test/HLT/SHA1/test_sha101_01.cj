//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from encoding import hex.*
from std import unittest.testmacro.*
from cryptocj import sha1cj.*
from cryptocj import utils.*

@Test
public class TestSHA101{
    //正常加密
    @TestCase
    public func test_sha01_01():Unit{
        var data="34fsdfsdf"
        var md=Array<UInt8>(SHA_DIGEST_LENGTH,item:15)
        var res_array=sha1(data.toUtf8Array(),md)
        var res=toHexString(md)
        @Assert(res,"b42f2f36b8bc7bcdc56879e504fc60984f04c1d2")
    }
    //加密内容为空
    @TestCase
    public func test_sha01_02():Unit{
        var data=""
        var len=Int32(data.size)
        var md=Array<UInt8>(SHA_DIGEST_LENGTH,item:15)
        var flag=1
        try{
            var res_array=sha1(data.toUtf8Array(),md)
        }catch(e:Exception){
            if(e.toString().contains("The data cannot be empty")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //加密超长字符串
    @TestCase
    public func test_sha01_03():Unit{
        var data=""
        for (i in 0..1000){
            data+=i.toString()
        }
        var md=Array<UInt8>(SHA_DIGEST_LENGTH,item:15)
        var res_array=sha1(data.toUtf8Array(),md)
        var res=toHexString(md)
        @Assert(res,"fcf671e89fb905364a64b6f42704b86ec1a5a3b8")
    }
    //加密字符串有特殊字符
    @TestCase
    public func test_sha01_04():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(SHA_DIGEST_LENGTH,item:15)
        var res_array=sha1(data.toUtf8Array(),md)
        var res=toHexString(md)
        @Assert(res,"7147d3ed24069346853cca526649af49b0508420")
    }
    //md.size<20
    @TestCase
    public func test_sha01_05():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(0,item:15)    
        var flag=1
        try{
            var res_array=sha1(data.toUtf8Array(),md)
        }catch(e:Exception){
            if(e.toString().contains("The length of md should be 20")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //md.size>20
    @TestCase
    public func test_sha01_06():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(21,item:15)
        var flag=1
        try{
            var res_array=sha1(data.toUtf8Array(),md)
        }catch(e:Exception){
            if(e.toString().contains("The length of md should be 20")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
}