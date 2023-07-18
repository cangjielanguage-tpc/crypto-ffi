//3rd_party_lib:crypto4cj/build/crypto4cj
//dependence:commonRC2.cj
from std import unittest.*
from std import collection.*
from std import unittest.testmacro.*
from crypto4cj import rc2cj.*
from crypto4cj import utils.*
from encoding import hex.*
from encoding import base64.*
from std import math.*
/**************public func rc2CbcEncrypt(inside: Array<UInt8>, out: Array<UInt8>, ks: RC2KEY, iv: Array<UInt8>, enc: Int32): Unit***********/
@Test
public class TestRC2Cbc03{
    var rc2en=RC2KEY()
    var rc2de=RC2KEY()
    //原始字符串
    var originStr="34fsdfsdfdsadasdasda3434"
    //加密后字符串
    var expStr="56c5b410620a35183b259a972abd536c451ee57dc963d47f"
    //初始化参数
    public override func beforeEach(): Unit{
        rc2en=RC2KEY()
        rc2de=RC2KEY()
    }
    //未设置密钥加密
    @TestCase
    public func test_rc2cbc03_01():Unit{
        var exceptionFlag=1
        try{
            cbcEncrypt(rc2en,originStr,expStr)
        }catch(e:Exception){
            if(e.toString().contains("Please set the key first.")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)

    }
     //未设置密钥解密
    @TestCase
    public func test_rc2cbc03_02():Unit{
        var exceptionFlag=1
        try{
            cbcDecrypt(rc2de,expStr,originStr)
        }catch(e:Exception){
            if(e.toString().contains("Please set the key first.")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
}