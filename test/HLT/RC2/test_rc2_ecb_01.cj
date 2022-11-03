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
public class TestRC2Ecb01{
    var rc2en=RC2KEY()
    var rc2de=RC2KEY()
    //原始字符串
    var originStr="34fsdfsdfdsadasdasda3434"
    //加密后字符串
    var expStr="cff6c40c826158b54fdf933e9d86ca9eb7318ede2d1466d9"
    var key="34fsdfsdf"   //密钥字段
    var bits:Int32=1024   //密钥位数
    //初始化参数
    public override func beforeEach(): Unit{
        rc2en=RC2KEY()
        rc2de=RC2KEY()
        setRC2Key(rc2en,key,bits)
        setRC2Key(rc2de,key,bits)
    }
    //加密：inside.size!=0,out.size=8,key已设置密钥
    @TestCase
    public func test_rc2ecb01_01():Unit{
        var testResult=ecbEncrypt(rc2en,originStr,expStr)
        @Assert(testResult,0)
    }

    //解密：inside.size!=0,out.size=8,key已设置密钥
    @TestCase
    public func test_rc2ecb01_02():Unit{
        var testResult=ecbDecrypt(rc2de,expStr,originStr)
        @Assert(testResult,0)
    }


    //加密，enc=1
    @TestCase
    public func test_rc2ecb01_03():Unit{
        var inside=arrayTo2Array(originStr.toUtf8Array(), 8)
        var out=Array<UInt8>(8,item:13)
        var all=ArrayList<UInt8>()
        for (i in inside){
            rc2EcbEncrypt(i,out,rc2en,1)
            all.appendAll(out)
        }
        var temp=toHexString(Array<UInt8>(all))
        @Assert(temp,expStr)
    }
    //解密：enc=0
    @TestCase
    public func test_rc2ecb01_04():Unit{
        var inside=arrayTo2Array(fromHexString(expStr).getOrThrow(), 8)
        var out=Array<UInt8>(8,item:13)
        var all=ArrayList<UInt8>()
        for (i in inside){
            rc2EcbEncrypt(i,out,rc2de,0)
            all.appendAll(out)
        }
        var temp=String.fromUtf8(Array<UInt8>(all))
        @Assert(temp,originStr)
    }
    //inside.size==0
    @TestCase
    public func test_rc2ecb01_05():Unit{
        var testResult=ecbEncrypt(rc2en,"","")
        @Assert(testResult,0)
    }
    //out.size!=8
    @TestCase
    public func test_rc2ecb01_06():Unit{
        var outside=Array<UInt8>(9,item:0)
        var exceptionFlag=1
        try{
            var testResult=ecbEncrypt(rc2en,originStr,expStr,out:outside)
        }catch(e:CryptoException){
            if(e.toString().contains("The out length should be 8 byte")){
                println(e.toString())
                exceptionFlag=0
            }else{
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
    //out.size==0
    @TestCase
    public func test_rc2ecb01_07():Unit{
        var outside=Array<UInt8>(0,item:0)
        var exceptionFlag=1
        try{
            var testResult=ecbEncrypt(rc2en,originStr,expStr,out:outside)
        }catch(e:CryptoException){
            if(e.toString().contains("The out length should be 8 byte")){
                exceptionFlag=0
            }else{
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
    //重复设置加密密钥
    @TestCase
    public func test_rc2ecb01_08():Unit{
        key="after"
        setRC2Key(rc2en,key,bits)
        var testResult=ecbEncrypt(rc2en,originStr,expStr)
        @Assert(testResult,1)
    }
    //重复设置解密密钥
    @TestCase
    public func test_rc2ecb01_09():Unit{
        key="after"
        setRC2Key(rc2de,key,bits)

        var exceptionFlag=1
        try{
            var testResult=ecbDecrypt(rc2de,expStr,originStr)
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