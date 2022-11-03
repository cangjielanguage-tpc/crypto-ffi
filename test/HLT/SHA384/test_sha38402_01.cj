//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from encoding import hex.*
from std import unittest.testmacro.*
from cryptocj import sha384cj.*
from cryptocj import utils.*

@Test
public class TestSHA38402{
    //正常加密
    @TestCase
    public func test_sha38402_01():Unit{
        var sha384=SHA384CTX()
        var data="34fsdfsdf"
        var len=Int32(data.size)
        var up01=sha384Update(sha384,data)
        var md=Array<UInt8>(SHA384_DIGEST_LENGTH,item:15)
        var res_array=sha384Final(md,sha384)
        var res=toHexString(md)
        @Assert(res,"37b2dbdd79009040c0286904202a7f78a9f6912a2cdbdebc24b9597cbd5885ea1883fdaa6c9b918070d0a4603303ec9f")
    }                   
    //加密内容为空
    @TestCase
    public func test_sha38402_02():Unit{
        var sha384=SHA384CTX()
        var data=""
        var len=Int32(data.size)
        var flag=1
        try{
            var up01=sha384Update(sha384,data)
        }catch(e:CryptoException){
            if(e.toString().contains("The data can not be empty")){
                 flag=0
            }
        }
        @Assert(flag,0)
    }
    //加密超长字符串
    @TestCase
    public func test_sha38402_03():Unit{
        var sha384=SHA384CTX()
        var data=""
        for (i in 0..1000){
            data+=i.toString()
        }
        var len=Int32(data.size)
        var up01=sha384Update(sha384,data)
        var md=Array<UInt8>(SHA384_DIGEST_LENGTH,item:15)
        var res_array=sha384Final(md,sha384)
        var res=toHexString(md)
        @Assert(res,"983326601ee43d8a8bc1b6df1694513b4dead0a7331abaff022cdd98c649af35375645f825bce3d2cbd9dabfb80f1645")
    }
    //加密字符串有特殊字符
    @TestCase
    public func test_sha38402_04():Unit{
        var sha384=SHA384CTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        var up01=sha384Update(sha384,data)
        var md=Array<UInt8>(SHA384_DIGEST_LENGTH,item:15)
        var res_array=sha384Final(md,sha384)
        var res=toHexString(md)
        @Assert(res,"32abac67d5abce2369a96f7182a5a69766a46d788e9467cb52c29a50118f3a1b0c2baad8ca40e6f6f439f4282d749c41")
    }
    //md.size<48
    @TestCase
    public func test_sha38402_05():Unit{
        var sha384=SHA384CTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        var up01=sha384Update(sha384,data)
        var md=Array<UInt8>(0,item:15)
        var flag=1
        try{
            var res_array=sha384Final(md,sha384)
        }catch(e:CryptoException){
            if(e.toString().contains("The length of md should be 48")){
                 flag=0
            }
        }
        @Assert(flag,0)
    }
    //md.size>48
    @TestCase
    public func test_sha38402_06():Unit{
        var sha384=SHA384CTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        var up01=sha384Update(sha384,data)
        var md=Array<UInt8>(49,item:15)
        var flag=1
        try{
            var res_array=sha384Final(md,sha384)
        }catch(e:CryptoException){
            if(e.toString().contains("The length of md should be 48")){
                 flag=0
            }
        }
        @Assert(flag,0)
    }
    //合并加密
    @TestCase
    public func test_sha38402_07():Unit{
        var sha384=SHA384CTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        sha384Update(sha384,data)
        sha384Update(sha384,data)          
        var md=Array<UInt8>(SHA384_DIGEST_LENGTH,item:15)        
        var res_array=sha384Final(md,sha384)
        var res=toHexString(md)
        @Assert(res,"40df6f8f2fff8b2cad41371d7bc3184b0e893b21d3f10bdb0bbca4f4d7f72f2d27b0c6e80fc201308298de941ab9f14a")
    }           
}