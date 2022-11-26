//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from encoding import hex.*
from std import unittest.testmacro.*
from cryptocj import sha384cj.*
from cryptocj import utils.*

@Test
public class TestSHA38401{
    //正常加密
    @TestCase
    public func test_sha38401_01():Unit{
        var data="34fsdfsdf"
        var md=Array<UInt8>(SHA384_DIGEST_LENGTH,item:15)//SHA384_DIGEST_LENGTH=48        
        var res_array=sha384(data.toUtf8Array(),md)
        var res=toHexString(md)
        @Assert(res,"37b2dbdd79009040c0286904202a7f78a9f6912a2cdbdebc24b9597cbd5885ea1883fdaa6c9b918070d0a4603303ec9f")
    }
    //空字符串加密
    @TestCase
    public func test_sha38401_02():Unit{
        var data=""
        var md=Array<UInt8>(SHA384_DIGEST_LENGTH,item:15)//SHA384_DIGEST_LENGTH=48
        var flag=1
        try{
            var res_array=sha384(data.toUtf8Array(),md)
        }catch(e:CryptoException){
            if(e.toString().contains("The data cannot be empty")){
                 flag=0
            }
        }
        @Assert(flag,0)
    }
    //超长字符串加密
    @TestCase
    public func test_sha38401_03():Unit{
        var data=""
        for (i in 0..1000){
            data+=i.toString()
        }
        var md=Array<UInt8>(SHA384_DIGEST_LENGTH,item:15)//SHA384_DIGEST_LENGTH=48
        var res_array=sha384(data.toUtf8Array(),md)
        var res=toHexString(md)
        @Assert(res,"983326601ee43d8a8bc1b6df1694513b4dead0a7331abaff022cdd98c649af35375645f825bce3d2cbd9dabfb80f1645")
    }
    //含特殊值字符串加密
    @TestCase
    public func test_sha38401_04():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(SHA384_DIGEST_LENGTH,item:15)//SHA384_DIGEST_LENGTH=48        
        var res_array=sha384(data.toUtf8Array(),md)
        var res=toHexString(md)
        @Assert(res,"32abac67d5abce2369a96f7182a5a69766a46d788e9467cb52c29a50118f3a1b0c2baad8ca40e6f6f439f4282d749c41")
    }
    //md.size<48
    @TestCase
    public func test_sha38401_05():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(0,item:15)
        var flag=1
        try{
            var res_array=sha384(data.toUtf8Array(),md)
        }catch(e:CryptoException){
            if(e.toString().contains("The length of md should be 48")){
                 flag=0
            }
        }
        @Assert(flag,0)
    }
    //md.size>48
    @TestCase
    public func test_sha38401_06():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(49,item:15)
        var flag=1
        try{
            var res_array=sha384(data.toUtf8Array(),md)
        }catch(e:CryptoException){
            if(e.toString().contains("The length of md should be 48")){
                 flag=0
            }
        }
        @Assert(flag,0)
    }
}