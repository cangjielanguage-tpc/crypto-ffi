//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from encoding import hex.*
from std import unittest.testmacro.*
from cryptocj import sha512cj.*
from cryptocj import utils.*

@Test
public class TestSHA51201{
    //正常加密
    @TestCase
    public func test_sha51201_01():Unit{
        var data="34fsdfsdf"
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)//SHA512_DIGEST_LENGTH=64        
        var res_array=sha512(data.toUtf8Array(),md)
        var res=toHexString(md)
        @Assert(res,"e81970b044d9f3b6260932848e447f89639bc8089e948684eb97bb72f2a4d8b298f3edb45270e211347b7a04f8b3d20c281e5cd6799987bdbf003c88e6c756cd")      
    }
    //空字符串加密
    @TestCase
    public func test_sha51201_02():Unit{
        var data=""
        var len=Int32(data.size)
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)//SHA512_DIGEST_LENGTH=64        

        var flag=1
        try{
            var res_array=sha512(data.toUtf8Array(),md)
        }catch(e:Exception){
            if(e.toString().contains("The data cannot be empty")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //超长字符串加密
    @TestCase
    public func test_sha51201_03():Unit{
        var data=""
        for (i in 0..1000){
            data+=i.toString()
        }
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)//SHA512_DIGEST_LENGTH=64        
        var res_array=sha512(data.toUtf8Array(),md)
        var res=toHexString(md)
        @Assert(res,"b8ee3a44a1f37c52ca35e3871349b75989d8ee26d39bd7d79218b591250d4003f8172e5f49eefc06a3e4789ab31584befa5e8caa5be8789dc13297b157fb4b46")      
    }
    //含特殊值字符串加密
    @TestCase
    public func test_sha51201_04():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)//SHA512_DIGEST_LENGTH=64        
        var res_array=sha512(data.toUtf8Array(),md)
        var res=toHexString(md)
        @Assert(res,"9ae6e059a25ab87db85be82b5dc982681832afcfde4df278fc035c168ef624452d29e39eb1ad01d07f2abf2b55d4b241222a42b037c211a654da55e0da0c5d2b")      
    }
    //md.size<64
    @TestCase
    public func test_sha51201_05():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(0,item:15)
        var flag=1
        try{
            var res_array=sha512(data.toUtf8Array(),md)
        }catch(e:Exception){
            if(e.toString().contains("The length of md should be 64")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //md.size>64
    @TestCase
    public func test_sha51201_06():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(65,item:15)
        var flag=1
        try{
            var res_array=sha512(data.toUtf8Array(),md)
        }catch(e:Exception){
            if(e.toString().contains("The length of md should be 64")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
}