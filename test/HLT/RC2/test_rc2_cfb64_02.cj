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
public class TestRC2Cfb6402{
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
    //enc!=0 && enc!=1
    @TestCase
    public func test_rc2cfb6402_01():Unit{
        var ievc="88888888".toUtf8Array()
        var inside=arrayTo2Array(originStr.toUtf8Array(), 8)
        var out=Array<UInt8>(8,item:13)
        var all=ArrayList<UInt8>()
        for (i in inside){
            rc2Cfb64Encrypt(i,out,rc2en,ievc,Int32(ievc.size-1),3)
            all.appendAll(out)
        }
        var temp=toHexString(Array<UInt8>(all))
        @Assert(temp,expStr)
    }
    //ivec.size==0
    @TestCase
    public func test_rc2cfb6402_02():Unit{
        var exceptionFlag=1
        try{
            var testResult=cfb64Encrypt(rc2en,originStr,expStr,iv:"")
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
    public func test_rc2cfb6402_03():Unit{
        expStr="0b0c5e4b5c5e4b5c6d682d2a383f38380c1b494b0b0b0b0c"
        var testResult=cfb64Encrypt(rc2en,originStr,expStr,iv:"88888888888888888")
        @Assert(testResult,0)
        var testResultDe=cfb64Decrypt(rc2de,expStr,originStr,iv:"88888888888888888")
        @Assert(testResultDe,0)
    }
    //8<ivec.size=<16
    @TestCase
    public func test_rc2cfb6402_04():Unit{
        expStr="0ba68e5d13af0a276d4a9a010bda69c00cca92acc11a91b9"
        var testResult=cfb64Encrypt(rc2en,originStr,expStr,iv:"8888888888888888")
        @Assert(testResult,0)
        var testResultDe=cfb64Decrypt(rc2de,expStr,originStr,iv:"8888888888888888")
        @Assert(testResultDe,0)
    }
    //ivec.size=5
    @TestCase
    public func test_rc2cfb6402_05():Unit{
        expStr="0b346673d04b2f89daabf6bb03968bda1e6ea4ff0f2581cf"
        var testResult=cfb64Encrypt(rc2en,originStr,expStr,iv:"88888")
        @Assert(testResult,0)
        var testResultDe=cfb64Decrypt(rc2de,expStr,originStr,iv:"88888")
        @Assert(testResultDe,0)
    }
}