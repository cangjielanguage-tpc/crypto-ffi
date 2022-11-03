//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from encoding import hex.*
from std import unittest.testmacro.*
from cryptocj import sha224cj.*
from cryptocj import utils.*

@Test
public class TestSHA22402{
    //正常加密
    @TestCase
    public func test_sha22402_01():Unit{
        var sha224=SHA224CTX()
        var data="34fsdfsdf"
        var len=Int32(data.size)
        var up01=sha224Update(sha224,data)
        var md=Array<UInt8>(SHA224_DIGEST_LENGTH,item:15) 
        var res_array=sha224Final(md,sha224)
        var res=toHexString(md)
        @Assert(res,"2611a5a1ca95ea1c4cfbfe82c5c8b3a0eb18521e842a1cf68f85f20f")
    }                   
    //加密内容为空
    @TestCase
    public func test_sha22402_02():Unit{
        var sha224=SHA224CTX()
        var data=""
        var flag=1
        try{
            var up01=sha224Update(sha224,data)
        }catch(e:Exception){
            if(e.toString().contains("The data can not be empty")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //加密超长字符串
    @TestCase
    public func test_sha22402_03():Unit{
        var sha224=SHA224CTX()
        var data=""
        for (i in 0..1000){
            data+=i.toString()
        }
        var len=Int32(data.size)
        var up01=sha224Update(sha224,data)
        var md=Array<UInt8>(SHA224_DIGEST_LENGTH,item:15)
        var res_array=sha224Final(md,sha224)
        var res=toHexString(md)
        @Assert(res,"79144ef92ed0ef3b49390b26ced639b890ab42cff0d049647bfe8c49")
    }
    //加密字符串有特殊字符
    @TestCase
    public func test_sha22402_04():Unit{
        var sha224=SHA224CTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        var up01=sha224Update(sha224,data)
        var md=Array<UInt8>(SHA224_DIGEST_LENGTH,item:15)
        var res_array=sha224Final(md,sha224)
        var res=toHexString(md)
        @Assert(res,"02810e6afdf8aeaa07dbff804d71e268e5126994611d322c95e628ed")
    }
    //md.size<28
    @TestCase
    public func test_sha22402_05():Unit{
        var sha224=SHA224CTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        var up01=sha224Update(sha224,data)
        var md=Array<UInt8>(0,item:15)
        var flag=1
        try{
            var res_array=sha224Final(md,sha224)
        }catch(e:Exception){
            if(e.toString().contains("The length of md should be 28")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //md.size>28
    @TestCase
    public func test_sha22402_06():Unit{
        var sha224=SHA224CTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        var up01=sha224Update(sha224,data)
        var md=Array<UInt8>(29,item:15)
        var flag=1
        try{
            var res_array=sha224Final(md,sha224)
        }catch(e:Exception){
            if(e.toString().contains("The length of md should be 28")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //合并加密
    @TestCase
    public func test_sha22402_07():Unit{
        var sha224=SHA224CTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        sha224Update(sha224,data)
        sha224Update(sha224,data)
        var md=Array<UInt8>(SHA224_DIGEST_LENGTH,item:15)
        var res_array=sha224Final(md,sha224)
        var res=toHexString(md)
        @Assert(res,"baa20620b8c6f1aba8261e484a251f7641e5f4e1ee66d7859d48f9e9")
    }
}