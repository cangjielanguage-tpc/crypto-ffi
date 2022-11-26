//3rd_party_lib:cryptocj/build/cryptocj

from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import md5cj.*
from cryptocj import utils.*

@Test
public class TestMD501{
    //md.size=16 && data 为普通字符串，生成默认32位字符串
    @TestCase
    public func test_md501_01():Unit{
        var data="34fsdfsdf"
        var md=Array<UInt8>(16,item:15)
        var res_array=md5(data.toUtf8Array(),md)
        var res=md5HexToString(md)
        @Assert(res,"d442347b93985d6f1e8533d601eb4860")      
    }
    //md.size>16 && data 为普通字符串，生成默认32位字符串
    @TestCase
    public func test_md501_02():Unit{
        var data="34fsdfsdf"
        var md=Array<UInt8>(32,item:15)
        var res_array=md5(data.toUtf8Array(),md)
        var res=md5HexToString(md)
        @Assert(res,"d442347b93985d6f1e8533d601eb4860")
    }
    //md.size<16 && data 为普通字符串，生成默认32位字符串
    @TestCase
    public func test_md501_03():Unit{
        var data="34fsdfsdf"
        var md=Array<UInt8>(15,item:15)
        var flag=1
        try{
            var res_array=md5(data.toUtf8Array(),md)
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
    public func test_md501_04():Unit{
        var data="34fsdfsdf"
        var md=Array<UInt8>(0,item:15)
        var flag=1
        try{
            var res_array=md5(data.toUtf8Array(),md)
        }catch(e:CryptoException){
            if(e.toString().contains("The length of md is greater than or equal to 16."))
            {
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //data 为空字符串，生成默认32位字符串
    @TestCase
    public func test_md501_05():Unit{
        var data=""
        var md=Array<UInt8>(16,item:15)
        var flag=1
        try{
             md5(data.toUtf8Array(),md)
        }catch(e:CryptoException){
            if(e.toString().contains("The data cannot be empty"))
            {
                flag=0
            }
        }
        @Assert(flag,0)
    }
    //data 为带空格特殊符号的字符串，生成默认32位字符串
    @TestCase
    public func test_md501_06():Unit{
        var data="gfsg %&*sdgsf  g"
        var md=Array<UInt8>(16,item:15)
        var res_array=md5(data.toUtf8Array(),md)
        var res=md5HexToString(md)
        @Assert(res,"84431c59deb0dc5bec7d3876db4423a2")
    }
    //data 较长字符串
    @TestCase
    public func test_md501_07():Unit{
        var data=""
        for(i in 0..1000){
           data=data+i.toString()
        }
        var md=Array<UInt8>(16,item:15)
        var res_array=md5(data.toUtf8Array(),md)
        var res=md5HexToString(md)
        @Assert(res,"6b21c4a111ac178feacf9ec9d0c71f17")
    }
}