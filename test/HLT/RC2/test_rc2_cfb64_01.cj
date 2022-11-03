//3rd_party_lib:cryptocj/build/cryptocj
//dependence:commonRC2.cj
from std import unittest.*
from std import collection.*
from std import unittest.testmacro.*
from cryptocj import rc2cj.*
from cryptocj import utils.*
from encoding import hex.*
from encoding import base64.*
from std import math.*
/**************public func rc2cfb64Encrypt(inside: Array<UInt8>, out: Array<UInt8>, ks: RC2KEY, iv: Array<UInt8>, enc: Int32): Unit***********/
@Test
public class TestRC2Cfb6401{
    var rc2en=RC2KEY()
    var rc2de=RC2KEY()
    //原始字符串
    var originStr="34fsdfsdfdsadasdasda3434"
    //加密后字符串
    var expStr="0bc65805f2a37186a475196170706e9125977481a408febb"
    var key="34fsdfsdf"   //密钥字段
    var bits:Int32=1024   //密钥位数
    //初始化参数
    public override func beforeEach(): Unit{
        rc2en=RC2KEY()
        rc2de=RC2KEY()
        setRC2Key(rc2en,key,bits)
        setRC2Key(rc2de,key,bits)
    }
    //正向流程：加密/解密
    @TestCase
    public func test_rc2cfb6401_01():Unit{
        var testResult=cfb64Encrypt(rc2en,originStr,expStr)
        @Assert(testResult,0)
        var testResultDe=cfb64Decrypt(rc2de,expStr,originStr)
        @Assert(testResultDe,0)
    }
    //重置密钥后生效最新的密钥
    @TestCase
    public func test_rc2cfb6401_02():Unit{
        var testResult=cfb64Encrypt(rc2en,originStr,expStr)
        @Assert(testResult,0)

        key="1234545566"
        setRC2Key(rc2en,key,bits)
        testResult=cfb64Encrypt(rc2en,originStr,expStr)
        @Assert(testResult,1)

        testResult=cfb64Decrypt(rc2de,expStr,originStr)
        @Assert(testResult,0)

        setRC2Key(rc2de,key,bits)
        var exceptionFlag=1
        try{
            testResult=cfb64Decrypt(rc2de,expStr,originStr)
        }catch(e:IllegalArgumentException){
            if(e.toString().contains("Invalid utf8 byte sequence")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //inside.size=0
    @TestCase
    public func test_rc2cfb6401_03():Unit{
        var ievc="88888888".toUtf8Array()
        var inside="".toUtf8Array()
        var out=Array<UInt8>(8,item:13)
        var exceptionFlag=1
        try{
            rc2Cfb64Encrypt(inside,out,rc2de,ievc,Int32(ievc.size-1),RC2_DECRYPT)
        }catch(e:CryptoException){
            if(e.toString().contains("The inside or iv cannot be empty")){
                exceptionFlag=0
            }else{
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
    //out.size!=8
    @TestCase
    public func test_rc2cfb6401_04():Unit{
        var outside=Array<UInt8>(9,item:13)
        var exceptionFlag=1
        try{
            var testResult=cfb64Encrypt(rc2en,originStr,expStr,out:outside)
        }catch(e:CryptoException){
            if(e.toString().contains("The out length should be 8 byte")){
                exceptionFlag=0
            }else{
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
    //out.size!=8
    @TestCase
    public func test_rc2cfb6401_05():Unit{
        var outside=Array<UInt8>(7,item:13)
        var exceptionFlag=1
        try{
            var testResult=cfb64Encrypt(rc2en,originStr,expStr,out:outside)
        }catch(e:CryptoException){
            if(e.toString().contains("The out length should be 8 byte")){
                exceptionFlag=0
            }else{
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
    //num>=ievc.size
    @TestCase
    public func test_rc2cfb6401_06():Unit{
        var exceptionFlag=1
        try{
            var testResult=cfb64Encrypt(rc2en,originStr,expStr,iv:"88888888",num:8)
        }catch(e:CryptoException){
            if(e.toString().contains("The num is not in the index of ivec")){
                exceptionFlag=0
            }else{
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
    //num<0
    @TestCase
    public func test_rc2cfb6401_07():Unit{
        var exceptionFlag=1
        try{
            var testResult=cfb64Encrypt(rc2en,originStr,expStr,num:-1)
        }catch(e:CryptoException){
            if(e.toString().contains("The num is not in the index of ivec")){
                exceptionFlag=0
            }else{
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
}