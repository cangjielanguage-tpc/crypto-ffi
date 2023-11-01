//3rd_party_lib:crypto4cj/build/crypto4cj

from std import unittest.*
from std import unittest.testmacro.*
from crypto4cj import md5cj.*
from crypto4cj import utils.*

@Test
public class TestMD502{
//******************public func aesSetDecryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Int32*******************     
    //md.size=16 && data 为普通字符串，生成默认32位字符串
    @TestCase
    public func test_md502_01():Unit{
        var md501=MD5CTX()
        var data="34fsdfsdf".toArray()
        md5Update(md501,data)        
        var md=Array<UInt8>(16,item:15)
        md5Final(md,md501)
        var res=md5HexToString(md)
        @Assert(res,"d442347b93985d6f1e8533d601eb4860")      
    }
    //md.size>16 && data 为普通字符串，生成默认32位字符串
    @TestCase
    public func test_md502_02():Unit{
        var md501=MD5CTX()
        var data="34fsdfsdf".toArray()
        md5Update(md501,data)
        var md=Array<UInt8>(32,item:15)
        md5Final(md,md501)
        var res=md5HexToString(md)
        @Assert(res,"d442347b93985d6f1e8533d601eb4860")
    }
    //md.size<16 && data 为普通字符串，生成默认32位字符串
    @TestCase
    public func test_md502_03():Unit{
        var md501=MD5CTX()
        var data="34fsdfsdf".toArray()
        md5Update(md501,data)
        var md=Array<UInt8>(15,item:15)
        var flag=1
        try{
            md5Final(md,md501)
        }catch(e:CryptoException){
            if(e.toString().contains("The length of md is greater than or equal to 16."))
            {
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //md.size=0 && data 为普通字符串，生成默认32位字符串
    @TestCase
    public func test_md502_04():Unit{
        var md501=MD5CTX()
        var data="34fsdfsdf".toArray()
        md5Update(md501,data)
        var md=Array<UInt8>(0,item:15)
        var flag=1
        try{
            md5Final(md,md501)
        }catch(e:CryptoException){
            if(e.toString().contains("The length of md is greater than or equal to 16."))
            {
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //复合加密,生成32位字符串
    @TestCase
    public func test_md502_05():Unit{
        var md501=MD5CTX()
        var data="34fsdfsdf".toArray()
        md5Update(md501,data)
        md5Update(md501,data)
        var md=Array<UInt8>(32,item:15)
        md5Final(md,md501)
        var res=md5HexToString(md)
        @Assert(res,"8fa5c8f7540597f7115f7c98f6c3be2b")
    }
    //data 为空字符串
    @TestCase
    public func test_md502_06():Unit{
        var md501=MD5CTX()
        var data="".toArray()
        var flag=1
        try{
             md5Update(md501,data)
        }catch(e:CryptoException){
            if(e.toString().contains("The data cannot be empty"))
            {
                flag=0
            }
        }
        @Assert(flag,0)

    }
    //data 为空格特殊符号
    @TestCase
    public func test_md502_07():Unit{
        var md501=MD5CTX()
        var data="gfsg %&*sdgsf  g".toArray()
        md5Update(md501,data)
        var md=Array<UInt8>(16,item:15)
        md5Final(md,md501)
        var res=md5HexToString(md)
        @Assert(res,"84431c59deb0dc5bec7d3876db4423a2")

    }
    //md.size=16 && data 较长字符串
    @TestCase
    public func test_md502_08():Unit{
        var md501=MD5CTX()
        var data=""
        for(i in 0..1000){
           data = data + i.toString()
        }
        md5Update(md501,data.toArray())
        var md=Array<UInt8>(16,item:15)
        md5Final(md,md501)
        var res=md5HexToString(md)
        @Assert(res,"6b21c4a111ac178feacf9ec9d0c71f17")

    }
}