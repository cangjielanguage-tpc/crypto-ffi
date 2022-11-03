//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from encoding import hex.*
from std import unittest.testmacro.*
from cryptocj import sha1cj.*
from cryptocj import utils.*

@Test
public class TestSHA102{
    //正常加密
    @TestCase
    public func test_sha02_01():Unit{
        var sha=SHACTX()
        var data="34fsdfsdf"
        var len=Int32(data.size)
        var up01=sha1Update(sha,data)
        var md=Array<UInt8>(SHA_DIGEST_LENGTH,item:15)
        var res_array=sha1Final(md,sha)
        var res=toHexString(md)
        @Assert(res,"b42f2f36b8bc7bcdc56879e504fc60984f04c1d2")
    }
    //加密内容为空
    @TestCase
    public func test_sha02_02():Unit{
        var sha=SHACTX()
        var data=""
        var len=Int32(data.size)
        var flag=1
        try{
            var up01=sha1Update(sha,data)
        }catch(e:Exception){
            if(e.toString().contains("The data can not be empty")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //加密超长字符串
    @TestCase
    public func test_sha02_03():Unit{
        var sha=SHACTX()
        var data=""
        for (i in 0..1000){
            data+=i.toString()
        }
        var len=Int32(data.size)
        var up01=sha1Update(sha,data)
        var md=Array<UInt8>(SHA_DIGEST_LENGTH,item:15)
        var res_array=sha1Final(md,sha)
        var res=toHexString(md)
        @Assert(res,"fcf671e89fb905364a64b6f42704b86ec1a5a3b8")
    }
    //加密字符串有特殊字符
    @TestCase
    public func test_sha02_04():Unit{
        var sha=SHACTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        var up01=sha1Update(sha,data)
        var md=Array<UInt8>(SHA_DIGEST_LENGTH,item:15)
        var res_array=sha1Final(md,sha)
        var res=toHexString(md)
        @Assert(res,"7147d3ed24069346853cca526649af49b0508420")
    }
    //md.size<20
    @TestCase
    public func test_sha02_05():Unit{
        var sha=SHACTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        var up01=sha1Update(sha,data)
        var md=Array<UInt8>(0,item:15)
        var flag=1
        try{
            var res_array=sha1Final(md,sha)
        }catch(e:Exception){
            if(e.toString().contains("sha1Final: The length of md is equal to 20")){
                flag=0
            }
            println(e.toString())
        }
        @Assert(flag,0)
    }
    //md.size>20
    @TestCase
    public func test_sha02_06():Unit{
        var sha=SHACTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        sha1Update(sha,data)
        sha1Update(sha,data)
        var md=Array<UInt8>(21,item:15)
        var flag=1
        try{
            var res_array=sha1Final(md,sha)
        }catch(e:Exception){
            if(e.toString().contains("sha1Final: The length of md is equal to 20")){
                flag=0
            }
            println(e.toString())
        }
        @Assert(flag,0)
    }
    //合并加密
    @TestCase
    public func test_sha02_07():Unit{
        var sha=SHACTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        sha1Update(sha,data)
        sha1Update(sha,data)
        var md=Array<UInt8>(SHA_DIGEST_LENGTH,item:15)
        var res_array=sha1Final(md,sha)
        var res=toHexString(md)
        @Assert(res,"cdeb2d21655ac8168e789e5cc56544652cc3dd58")
    }
}