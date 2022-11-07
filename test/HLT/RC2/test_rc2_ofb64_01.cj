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
/**************public func rc2EcbEncrypt(inside: Array<UInt8>, out: Array<UInt8>, key: RC2KEY, enc: Int32): Unit***********/
@Test
public class TestRC2Ofb6401{
    var rc2en=RC2KEY()
    var rc2de=RC2KEY()
    //原始字符串
    var originStr="34fsdfsdfdsadasdasda3434"
    //加密后字符串
    var expStr="0ba68e5d13af0a27538d6077eb1e3918a0f637f587b95fb7"
    var key="34fsdfsdf"   //密钥字段
    var bits:Int32=1024   //密钥位数
    //初始化参数
    public override func beforeEach(): Unit{
        rc2en=RC2KEY()
        rc2de=RC2KEY()
        key="34fsdfsdf"
        bits=1024
        setRC2Key(rc2en,key,bits)
        setRC2Key(rc2de,key,bits)
        originStr="34fsdfsdfdsadasdasda3434"
        expStr="0ba68e5d13af0a27538d6077eb1e3918a0f637f587b95fb7"
    }
    //正向流程：加密/解密
    @TestCase
    public func test_rc2ofb6401_01():Unit{
        var testResult=ofb64Encrypt(rc2en,originStr,expStr)
        @Assert(testResult,0)
        var testResultDe=ofb64Decrypt(rc2de,expStr,originStr)
        @Assert(testResultDe,0)
    }
    //inside.size=0
    @TestCase
    public func test_rc2ofb6401_02():Unit{
        var inside="".toUtf8Array()
        var ievc="88888888".toUtf8Array()
        var out=Array<UInt8>(8,item:13)
        var exceptionFlag=1
        try{
            rc2Ofb64Encrypt(inside,out,rc2en,ievc,7)
        }catch(e:Exception){
            if(e.toString().contains("The inside or iv cannot be empty")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //out.size!=8
    @TestCase
    public func test_rc2ofb6401_03():Unit{
        var outside=Array<UInt8>(9,item:0)
        var exceptionFlag=1
        try{
            var testResult=ofb64Encrypt(rc2en,originStr,expStr,out:outside)
        }catch(e:Exception){
            if(e.toString().contains("The out length should be 8 byte.")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
        exceptionFlag=1
        outside=Array<UInt8>(7,item:0)
        try{
            var testResult=ofb64Encrypt(rc2en,originStr,expStr,out:outside)
        }catch(e:Exception){
            if(e.toString().contains("The out length should be 8 byte.")){
                exceptionFlag=0
            }
        }
         @Assert(exceptionFlag,0)
    }
    //ievc.size==0
    @TestCase
    public func test_rc2ofb6401_04():Unit{
        var exceptionFlag=1
        try{
            var testResult=ofb64Encrypt(rc2en,originStr,expStr,iv:"")
        }catch(e:Exception){
            if(e.toString().contains("The inside or iv cannot be empty")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //ievc.size>16
    @TestCase
    public func test_rc2ofb6401_05():Unit{
        expStr="0ba68e5d13af0a27538d6077eb1e3918a0f637f587b95fb7"
        var testResult=ofb64Encrypt(rc2en,originStr,expStr,iv:"8888888888888888")
        @Assert(testResult,0)
    }
    //ievc.size<8
    @TestCase
    public func test_rc2ofb6401_06():Unit{
        expStr="33ced6a646b704433460c96e5bab8f84243835cd0f478fd4"
        var testResult=ofb64Encrypt(rc2en,originStr,expStr,iv:"8")
        @Assert(testResult,0)
    }
    //num>=RC2_BLOCK
    @TestCase
    public func test_rc2ofb6401_07():Unit{
        var exceptionFlag=1
        try{
            var testResult=ofb64Encrypt(rc2en,originStr,expStr,num:Int32(8))
        }catch(e:Exception){
            if(e.toString().contains("0 <= num < 8")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //num<0
    @TestCase
    public func test_rc2ofb6401_08():Unit{
        var exceptionFlag=1
        try{
            var testResult=ofb64Encrypt(rc2en,originStr,expStr,num:Int32(-1))
        }catch(e:Exception){
            if(e.toString().contains("0 <= num < 8")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
}