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
public class TestRC2Ecb02{
    var rc201=RC2KEY()
    var originStr="34fsdfsdfdsadasdasda3434"
    var expStr="cff6c40c826158b54fdf933e9d86ca9eb7318ede2d1466d9"
    //初始化参数
    public override func beforeEach(): Unit{
        rc201=RC2KEY()
    }
     //未设置密钥，加密
    @TestCase
    public func test_rc2ecb02_01():Unit{
        var exceptionFlag=1
        try{
            var testResult=ecbEncrypt(rc201,originStr,expStr)
        }catch(e:CryptoException){
            if(e.toString().contains("Please set the key first")){
                exceptionFlag=0
            }else{
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
    //未设置密钥，解密
    @TestCase
    public func test_rc2ecb02_02():Unit{
        var exceptionFlag=1
        try{
            var testResult=ecbDecrypt(rc201,expStr,originStr)
        }catch(e:CryptoException){
            if(e.toString().contains("Please set the key first")){
                exceptionFlag=0
            }else{
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
}