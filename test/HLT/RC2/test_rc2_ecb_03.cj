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
    //加解密使用不同的密钥对象
    @TestCase
    public func test_rc2ecb03_01():Unit{
        var testResult=ecbEncrypt(rc2en,originStr,expStr)
        @Assert(testResult,0)
        var testResultDe=ecbDecrypt(rc2de,expStr,originStr)
        @Assert(testResultDe,0)
    }
}