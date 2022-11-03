//3rd_party_lib:cryptocj/build/cryptocj
//dependence:commonRC4.cj


from std import unittest.*
from std import unittest.testmacro.*
from cryptocj import rc4cj.*
from cryptocj import utils.*
from encoding import hex.*
from encoding import base64.*

/********public func rc4setRC4Key(key: RC4KEY, data: Array<UInt8>): Unit********/
/********public func rc4(key: RC4KEY, indata: Array<UInt8>, outdata: Array<UInt8>): Unit***/
@Test
public class TestRC401{
    var originStr="helloword"
    var secureStr="Dqd7cGrLT0a7"
    var key="1234567891111111"
    var rc4En=RC4KEY()
    var rc4De=RC4KEY()
    //初始化参数
    public override func beforeEach(): Unit{
        originStr="helloword"
        secureStr="Dqd7cGrLT0a7"
        key="1234567891111111"
        rc4En=RC4KEY()
        rc4De=RC4KEY()
    }
    //设加密密钥-加密-设解密密钥与加密密钥一致-解密
    @TestCase
    public func test_rc401_01():Unit{
        setRC4Key(rc4En,key)
        var resultEn=rc4Encrypt(rc4En,originStr,originStr.size,secureStr)
        @Assert(resultEn,0)

        setRC4Key(rc4De,key)
        var resultDe=rc4Decrypt(rc4De,secureStr,originStr.size,originStr)
        @Assert(resultDe,0)
    }
   //重复设置加密密钥，最后一次生效
    @TestCase
    public func test_rc401_02():Unit{
        setRC4Key(rc4En,key)
        var otherkey="34fsdfsdf"
        setRC4Key(rc4En,otherkey)
        secureStr="qXwAWfSG5wPo"
        var resultEn=rc4Encrypt(rc4En,originStr,originStr.size,secureStr)
        @Assert(resultEn,0)

        setRC4Key(rc4De,otherkey)
        var resultDe=rc4Decrypt(rc4De,secureStr,originStr.size,originStr)
        @Assert(resultDe,0)
    }
    //重复设置解密密钥，最后一次生效
    @TestCase
    public func test_rc401_03():Unit{
        setRC4Key(rc4En,key)
        var resultEn=rc4Encrypt(rc4En,originStr,originStr.size,secureStr)
        @Assert(resultEn,0)

        setRC4Key(rc4De,key)
        var otherkey="34fsdfsdf"
        setRC4Key(rc4De,otherkey)
        var exceptionFlag=1
        try{
            var resultDe=rc4Decrypt(rc4De,secureStr,originStr.size,originStr)
        }catch(e:IllegalArgumentException){
            if(e.toString().contains("Invalid utf8 byte sequence")){
                exceptionFlag=0
            }else{
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
    //加解密秘钥不一致,解密错误
    @TestCase
    public func test_rc401_04():Unit{
        setRC4Key(rc4En,key)
        var resultEn=rc4Encrypt(rc4En,originStr,originStr.size,secureStr)
        @Assert(resultEn,0)
        var otherkey="3432423424234"
        setRC4Key(rc4De,otherkey)
        var exceptionFlag=1
        try{
            var resultDe=rc4Decrypt(rc4De,secureStr,originStr.size,originStr)
        }catch(e:IllegalArgumentException){
            if(e.toString().contains("Invalid utf8 byte sequence")){
                exceptionFlag=0
            }else{
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
    //indata.size=0
    @TestCase
    public func test_rc401_05():Unit{
        setRC4Key(rc4En,key)
        originStr=""
        var exceptionFlag=1
        try{
            var resultEn=rc4Encrypt(rc4En,originStr,originStr.size,secureStr)
        }catch(e:CryptoException){
            if(e.toString().contains("The indata or outdata cannot be empty")){
                 exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //outdata.size=0
    @TestCase
    public func test_rc401_06():Unit{
        setRC4Key(rc4En,key)
        var exceptionFlag=1
        try{
            var resultEn=rc4Encrypt(rc4En,originStr,0,secureStr)
        }catch(e:CryptoException){
            if(e.toString().contains("The indata or outdata cannot be empty")){
                 exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //outdata.size<indata.size
    @TestCase
    public func test_rc401_07():Unit{
        secureStr="Dqd7cGrLT0Y="
        setRC4Key(rc4En,key)
        var resultEn=rc4Encrypt(rc4En,originStr,originStr.size-1,secureStr)
        @Assert(resultEn,0)
        var otherkey="3432423424234"
        setRC4Key(rc4De,otherkey)

        var exceptionFlag=1
        try{
            var resultDe=rc4Decrypt(rc4De,secureStr,originStr.size-1,originStr)
        }catch(e:IllegalArgumentException){
            if(e.toString().contains("Invalid utf8 byte sequence")){
                exceptionFlag=0
            }else{
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
    //outdata.size>indata.size
    @TestCase
    public func test_rc401_08():Unit{
        secureStr="Dqd7cGrLT0a7AA=="
        setRC4Key(rc4En,key)
        var resultEn=rc4Encrypt(rc4En,originStr,originStr.size+1,secureStr)
        @Assert(resultEn,0)
        var otherkey="3432423424234"
        setRC4Key(rc4De,otherkey)

        var exceptionFlag=1
        try{
            var resultDe=rc4Decrypt(rc4De,secureStr,originStr.size+1,originStr)
        }catch(e:IllegalArgumentException){
            if(e.toString().contains("Invalid utf8 byte sequence")){
                exceptionFlag=0
            }else{
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
}