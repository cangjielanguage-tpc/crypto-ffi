//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from encoding import hex.*
from std import unittest.testmacro.*
from cryptocj import sha256cj.*
from cryptocj import utils.*

@Test
public class TestSHA25601{
    //正常加密
    @TestCase
    public func test_sha25601_01():Unit{
        var data="34fsdfsdf"
        var md=Array<UInt8>(SHA256_DIGEST_LENGTH,item:15)       
        var res_array=sha256(data.toUtf8Array(),md)
        var res=toHexString(md)
        @Assert(res,"65e1788b934d2da6b038432fc06f95a84e2146e94254537424aa38c903429c52")      
    }
    //加密内容为空 https://gitee.com/HW-PLLab/oauth4cj/issues/I6Z39A?from=project-issue
    // @TestCase
    // public func test_sha25601_02():Unit{
    //     var data=""
    //     var len=Int32(data.size)
    //     var md=Array<UInt8>(SHA256_DIGEST_LENGTH,item:15)       
    //     var flag=1
    //     try{
    //         var res_array=sha256(data.toUtf8Array(),md)
    //     }catch(e:Exception){
    //         if(e.toString().contains("The data cannot be empty")){
    //             flag=0
    //         }
    //     }
    //     @Assert(flag,0)
    // }
    //加密超长字符串
    @TestCase
    public func test_sha25601_03():Unit{
        var data=""
        for (i in 0..1000){
            data+=i.toString()
        }
        var md=Array<UInt8>(SHA256_DIGEST_LENGTH,item:15)//SHA256_DIGEST_LENGTH=32
        var res_array=sha256(data.toUtf8Array(),md)
        var res=toHexString(md)
        @Assert(res,"14e7fd93e3d8dd8d448b65a1ba7dbec9433c57e554b522831089eb2064ef1f34")
    }
    //加密字符串有特殊字符
    @TestCase
    public func test_sha25601_04():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(SHA256_DIGEST_LENGTH,item:15)       
        var res_array=sha256(data.toUtf8Array(),md)
        var res=toHexString(md)
        @Assert(res,"f594d46f5fdd164d4e512aa2bbe3bb0bdcad2cbce1a499365a3c169c941f9e4c")
    }
    //md.size<32
    @TestCase
    public func test_sha25601_05():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(0,item:15)
        var flag=1
        try{
            var res_array=sha256(data.toUtf8Array(),md)
        }catch(e:Exception){
            if(e.toString().contains("The length of md should be 32")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //md.size>32
    @TestCase
    public func test_sha25601_06():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(33,item:15)
        var flag=1
        try{
            var res_array=sha256(data.toUtf8Array(),md)
        }catch(e:Exception){
            if(e.toString().contains("The length of md should be 32")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
}