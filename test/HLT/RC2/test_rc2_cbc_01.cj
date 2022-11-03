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
/**************public func rc2CbcEncrypt(inside: Array<UInt8>, out: Array<UInt8>, ks: RC2KEY, iv: Array<UInt8>, enc: Int32): Unit***********/
@Test
public class TestRC2Cbc01{
    var rc2en=RC2KEY()
    var rc2de=RC2KEY()
    //原始字符串
    var originStr="34fsdfsdfdsadasdasda3434"
    //加密后字符串
    var expStr="56c5b410620a35183b259a972abd536c451ee57dc963d47f"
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
    public func test_rc2cbc01_01():Unit{
        var testResult=cbcEncrypt(rc2en,originStr,expStr)
        @Assert(testResult,0)
        var testResultDe=cbcDecrypt(rc2de,expStr,originStr)
        @Assert(testResultDe,0)
    }
    //重置密钥后生效最新的密钥
    @TestCase
    public func test_rc2cbc01_02():Unit{
        //默认秘钥加密
        var testResult=cbcEncrypt(rc2en,originStr,expStr)
        @Assert(testResult,0)

        //更新秘钥加密
        key="1234545566"
        setRC2Key(rc2en,key,bits)
        testResult=cbcEncrypt(rc2en,originStr,expStr)
        @Assert(testResult,1)

        //默认解密秘钥解密
        testResult=cbcDecrypt(rc2de,expStr,originStr)
        @Assert(testResult,0)
        //更新解密秘钥，解密
        setRC2Key(rc2de,key,bits)
        var exceptionFlag=1
        try{
            testResult=cbcDecrypt(rc2de,expStr,originStr)
        }catch(e:IllegalArgumentException){
            if(e.toString().contains("Invalid utf8 byte sequence")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //inside.size=0
    @TestCase
    public func test_rc2cbc01_03():Unit{
        var ievc="88888888".toUtf8Array()
        var inside="".toUtf8Array()
        var out=Array<UInt8>(8,item:13)
        var exceptionFlag=1
        try{
            rc2CbcEncrypt(inside,out,rc2de,ievc,RC2_DECRYPT)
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
    public func test_rc2cbc01_04():Unit{
        var outside=Array<UInt8>(9,item:13)
        var exceptionFlag=1
        try{
            var testResult=cbcEncrypt(rc2en,originStr,expStr,out:outside)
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
    public func test_rc2cbc01_05():Unit{
        var outside=Array<UInt8>(7,item:13)
        var exceptionFlag=1
        try{
            var testResult=cbcEncrypt(rc2en,originStr,expStr,out:outside)
        }catch(e:CryptoException){
            if(e.toString().contains("The out length should be 8 byte")){
                exceptionFlag=0
            }else{
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
}