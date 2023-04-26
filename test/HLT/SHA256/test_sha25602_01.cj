//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from encoding import hex.*
from std import unittest.testmacro.*
from cryptocj import sha256cj.*
from cryptocj import utils.*

@Test
public class TestSHA25602{
    //正常加密
    @TestCase
    public func test_sha25602_01():Unit{
        var sha256=SHA256CTX()
        var data="34fsdfsdf"
        var len=Int32(data.size)
        var up01=sha256Update(sha256,data)
        var md=Array<UInt8>(SHA256_DIGEST_LENGTH,item:15) 
        var res_array=sha256Final(md,sha256)
        var res=toHexString(md)
        @Assert(res,"65e1788b934d2da6b038432fc06f95a84e2146e94254537424aa38c903429c52")
    }
    // //加密内容为空 https://gitee.com/HW-PLLab/oauth4cj/issues/I6Z39A?from=project-issue
    // @TestCase
    // public func test_sha25602_02():Unit{
    //     var sha256=SHA256CTX()
    //     var data=""
    //     var len=Int32(data.size)
    //     var flag=1
    //     try{
    //         var up01=sha256Update(sha256,data)
    //     }catch(e:Exception){
    //         if(e.toString().contains("The data can not be empty")){
    //             flag=0
    //         }
    //     }
    //     @Assert(flag,0)
    // } 
    //加密超长字符串
    @TestCase
    public func test_sha25602_03():Unit{
        var sha256=SHA256CTX()
        var data=""
        for (i in 0..1000){
            data+=i.toString()
        }
        var len=Int32(data.size)
        var up01=sha256Update(sha256,data)
        var md=Array<UInt8>(SHA256_DIGEST_LENGTH,item:15)        
        var res_array=sha256Final(md,sha256)
        var res=toHexString(md)
        @Assert(res,"14e7fd93e3d8dd8d448b65a1ba7dbec9433c57e554b522831089eb2064ef1f34")
    }  
    //加密字符串有特殊字符
    @TestCase
    public func test_sha25602_04():Unit{
        var sha256=SHA256CTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        var up01=sha256Update(sha256,data)        
        var md=Array<UInt8>(SHA256_DIGEST_LENGTH,item:15)        
        var res_array=sha256Final(md,sha256)
        var res=toHexString(md)
        @Assert(res,"f594d46f5fdd164d4e512aa2bbe3bb0bdcad2cbce1a499365a3c169c941f9e4c")
    }      
    //md.size<32
    @TestCase
    public func test_sha25602_05():Unit{
        var sha256=SHA256CTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        var up01=sha256Update(sha256,data)
        var md=Array<UInt8>(0,item:15)
        var flag=1
        try{
            var res_array=sha256Final(md,sha256)
        }catch(e:Exception){
            if(e.toString().contains("The length of md should be 32")){
                flag=0
            }
        }
        @Assert(flag,0)
    } 
    //md.size>32
    @TestCase
    public func test_sha25602_06():Unit{
        var sha256=SHA256CTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        var up01=sha256Update(sha256,data)
        var md=Array<UInt8>(33,item:15)
        var flag=1
        try{
            var res_array=sha256Final(md,sha256)
        }catch(e:Exception){
            if(e.toString().contains("The length of md should be 32")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //合并加密
    @TestCase
    public func test_sha25602_07():Unit{
        var sha256=SHA256CTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        sha256Update(sha256,data)
        sha256Update(sha256,data)
        var md=Array<UInt8>(SHA256_DIGEST_LENGTH,item:15)
        var res_array=sha256Final(md,sha256)
        var res=toHexString(md)
        @Assert(res,"32080e82e5efe58c502a28e4ddaaac9f14b6dc8c53e16bb46ada2f58dfb91b21")
    }
}