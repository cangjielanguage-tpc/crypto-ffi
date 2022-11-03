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
public class TestRC2Cbc02{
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
    //enc!=0 && enc!=1
    @TestCase
    public func test_rc2cbc02_01():Unit{
        var ievc="88888888".toUtf8Array()
        var inside=arrayTo2Array(originStr.toUtf8Array(), 8)
        var out=Array<UInt8>(8,item:13)
        var all=ArrayList<UInt8>()
        for (i in inside){
            rc2CbcEncrypt(i,out,rc2en,ievc,3)
            all.appendAll(out)
        }
        var temp=toHexString(Array<UInt8>(all))
        @Assert(temp,expStr)
    }
    //ivec.size==0
    @TestCase
    public func test_rc2cbc02_02():Unit{
        var exceptionFlag=1
        try{
            var testResult=cbcEncrypt(rc2en,originStr,expStr,iv:"")
        }catch(e:CryptoException){
            if(e.toString().contains("The inside or iv cannot be empty")){
                exceptionFlag=0
            }else{
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
    //ivec.size>16
    @TestCase
    public func test_rc2cbc02_03():Unit{
        var testResult=cbcEncrypt(rc2en,originStr,expStr,iv:"88888888888888888")
        @Assert(testResult,0)
        var testResultDe=cbcDecrypt(rc2de,expStr,originStr,iv:"88888888888888888")
        @Assert(testResultDe,0)
    }
    //8<ivec.size=<16
    @TestCase
    public func test_rc2cbc02_04():Unit{
        var testResult=cbcEncrypt(rc2en,originStr,expStr,iv:"8888888888888888")
        @Assert(testResult,0)
        var testResultDe=cbcDecrypt(rc2de,expStr,originStr,iv:"8888888888888888")
        @Assert(testResultDe,0)
    }
    //ivec.size=5
    @TestCase
    public func test_rc2cbc02_05():Unit{
        expStr="0f4a6e06e99235853afdcfb57c5c95cd3b7dca402111db6b"
        var testResult=cbcEncrypt(rc2en,originStr,expStr,iv:"88888")
        @Assert(testResult,0)
        var testResultDe=cbcDecrypt(rc2de,expStr,originStr,iv:"88888")
        @Assert(testResultDe,0)
    }
    //ivec.size<5
    @TestCase
    public func test_rc2cbc02_06():Unit{
        expStr="868774573536e251e9168483e415820b7ded67de479b3ef9"
        var testResult=cbcEncrypt(rc2en,originStr,expStr,iv:"8")
        @Assert(testResult,0)
        var testResultDe=cbcDecrypt(rc2de,expStr,originStr,iv:"8")
        @Assert(testResultDe,0)
    }
}