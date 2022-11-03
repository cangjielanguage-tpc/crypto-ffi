//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from encoding import hex.*
from std import unittest.testmacro.*
from cryptocj import sha512cj.*
from cryptocj import utils.*

@Test
public class TestSHA51202{
    //正常加密
    @TestCase
    public func test_sha51202_01():Unit{
        var sha512=SHA512CTX()
        var data="34fsdfsdf"
        var up01=sha512Update(sha512,data)
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15) 
        var res_array=sha512Final(md,sha512)
        var res=toHexString(md)
        @Assert(res,"e81970b044d9f3b6260932848e447f89639bc8089e948684eb97bb72f2a4d8b298f3edb45270e211347b7a04f8b3d20c281e5cd6799987bdbf003c88e6c756cd")      
    }
    //空字符串加密
    @TestCase
    public func test_sha51202_02():Unit{
        var sha512=SHA512CTX()
        var data=""
        var flag=1
        try{
            var up01=sha512Update(sha512,data)
        }catch(e:Exception){
            if(e.toString().contains("The data can not be empty")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //超长字符串加密
    @TestCase
    public func test_sha51202_03():Unit{
        var sha512=SHA512CTX()
        var data=""
        for (i in 0..1000){
            data+=i.toString()
        }
        var up01=sha512Update(sha512,data)
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)
        var res_array=sha512Final(md,sha512)
        var res=toHexString(md)
        @Assert(res,"b8ee3a44a1f37c52ca35e3871349b75989d8ee26d39bd7d79218b591250d4003f8172e5f49eefc06a3e4789ab31584befa5e8caa5be8789dc13297b157fb4b46")
    }
    //含特殊值字符串加密
    @TestCase
    public func test_sha51202_04():Unit{
        var sha512=SHA512CTX()
        var data="fs 43 f^&%dsf"
        var up01=sha512Update(sha512,data)
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)
        var res_array=sha512Final(md,sha512)
        var res=toHexString(md)
        @Assert(res,"9ae6e059a25ab87db85be82b5dc982681832afcfde4df278fc035c168ef624452d29e39eb1ad01d07f2abf2b55d4b241222a42b037c211a654da55e0da0c5d2b")
    }
    //md.size<64
    @TestCase
    public func test_sha51202_05():Unit{
        var sha512=SHA512CTX()
        var data="fs 43 f^&%dsf"
        var up01=sha512Update(sha512,data)
        var md=Array<UInt8>(0,item:15)
        var flag=1
        try{
            var res_array=sha512Final(md,sha512)
        }catch(e:Exception){
            if(e.toString().contains("The length of md should be 64")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //md.size>64
    @TestCase
    public func test_sha51202_06():Unit{
        var sha512=SHA512CTX()
        var data="fs 43 f^&%dsf"
        var up01=sha512Update(sha512,data)
        var md=Array<UInt8>(65,item:15)
        var flag=1
        try{
            var res_array=sha512Final(md,sha512)
        }catch(e:Exception){
            if(e.toString().contains("The length of md should be 64")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //合并加解密
    @TestCase
    public func test_sha51202_07():Unit{
        var sha512=SHA512CTX()
        var data="fs 43 f^&%dsf"
        var len=Int32(data.size)
        sha512Update(sha512,data)
        sha512Update(sha512,data)
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)
        var res_array=sha512Final(md,sha512)
        var res=toHexString(md)
        @Assert(res,"6cee8fdb25f4578e0af8cc23a8021d235df61c06548f4318ad87ae0a17197ffca4e914b38c8c36316eb8bc82f51807aa01268839dc32e539f5bd576cd46dfc2c")
    }
}