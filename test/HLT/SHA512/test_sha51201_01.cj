//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from encoding import hex.*
from std import unittest.testmacro.*
from cryptocj import sha512cj.*
from cryptocj import utils.*

@Test
public class TestAes{
//******************public func aesSetDecryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Int32*******************     
    @TestCase
    public func test_sha51201_01():Unit{
        var data="34fsdfsdf"
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)//SHA512_DIGEST_LENGTH=64        
        var res_array=sha512(data,md)
        var res=toHexString(md)
        @Assert(res,"e81970b044d9f3b6260932848e447f89639bc8089e948684eb97bb72f2a4d8b298f3edb45270e211347b7a04f8b3d20c281e5cd6799987bdbf003c88e6c756cd")      
    }                        
    @TestCase
    public func test_sha51201_02():Unit{
        var data=""
        var len=Int32(data.size)
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)//SHA512_DIGEST_LENGTH=64        
        var res_array=sha512(data,md)
        var res=toHexString(md)
        @Assert(res,"cf83e1357eefb8bdf1542850d66d8007d620e4050b5715dc83f4a921d36ce9ce47d0d13c5d85f2b0ff8318d2877eec2f63b931bd47417a81a538327af927da3e")      
    }  
    @TestCase
    public func test_sha51201_03():Unit{
        var data=""
        for (i in 0..1000){
            data+=i.toString()
        }
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)//SHA512_DIGEST_LENGTH=64        
        var res_array=sha512(data,md)
        var res=toHexString(md)
        @Assert(res,"b8ee3a44a1f37c52ca35e3871349b75989d8ee26d39bd7d79218b591250d4003f8172e5f49eefc06a3e4789ab31584befa5e8caa5be8789dc13297b157fb4b46")      
    }   
    @TestCase
    public func test_sha51201_04():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(SHA512_DIGEST_LENGTH,item:15)//SHA512_DIGEST_LENGTH=64        
        var res_array=sha512(data,md)
        var res=toHexString(md)
        @Assert(res,"9ae6e059a25ab87db85be82b5dc982681832afcfde4df278fc035c168ef624452d29e39eb1ad01d07f2abf2b55d4b241222a42b037c211a654da55e0da0c5d2b")      
    }      
    @TestCase
    public func test_sha51201_05():Unit{
        var data="fs 43 f^&%dsf"
        var md=Array<UInt8>(0,item:15)    
        var res_array=sha512(data,md)
        var res=toHexString(md)
        @Assert(res,"")      
    }    
}