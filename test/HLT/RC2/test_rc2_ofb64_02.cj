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
/**************public func rc2Ofb64Encrypt(inside: Array<UInt8>, out: Array<UInt8>, schedule: RC2KEY, ivec: Array<UInt8>): Unit***********/
@Test
public class TestRC2Ofb6402{
    var rc2en=RC2KEY()
    var rc2de=RC2KEY()
    //原始字符串
    var originStr="34fsdfsdfdsadasdasda3434"
    //加密后字符串
    var expStr="330c5e4b5c5e4b5c665c4b595c594b5c614b5c590b0c0b0c"
    var key="34fsdfsdf"   //密钥字段
    var bits:Int32=1024   //密钥位数
    //初始化参数
    public override func beforeEach(): Unit{
        rc2en=RC2KEY()
        rc2de=RC2KEY()
    }
    //未设置密钥
    @TestCase
    public func test_rc2ofb6402_01():Unit{
        var exceptionFlag=1
        try{
            var testResult=ofb64Encrypt(rc2en,originStr,expStr)
        }catch(e:Exception){
            if(e.toString().contains("Please set the key first.")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //未设置密钥
    @TestCase
    public func test_rc2ofb6402_02():Unit{
        var exceptionFlag=1
        try{
            var testResultDe=ofb64Decrypt(rc2de,expStr,originStr)
        }catch(e:Exception){
            if(e.toString().contains("Please set the key first.")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
}