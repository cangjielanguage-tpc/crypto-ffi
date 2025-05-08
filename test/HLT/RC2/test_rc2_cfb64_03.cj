//3rd_party_lib:crypto-ffi/build/crypto_ffi
//dependence:commonRC2.cj
import std.unittest.*
import std.collection.*
import std.unittest.testmacro.*
import crypto_ffi.rc2cj.*
import crypto_ffi.utils.*
import stdx.encoding.hex.*
import stdx.encoding.base64.*
import std.math.*
/**************public func rc2CbcEncrypt(inside: Array<UInt8>, out: Array<UInt8>, ks: RC2KEY, iv: Array<UInt8>, enc: Int32): Unit***********/
@Test
public class TestRC2Cfb6403{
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
    }
    //未设置密钥加密
    @TestCase
    public func test_rc2cfb6403_01():Unit{
        var exceptionFlag=1
        try{
            cfb64Encrypt(rc2en,originStr,expStr)
        }catch(e:Exception){
            if(e.toString().contains("Please set the key first.")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)

    }
     //未设置密钥解密
    @TestCase
    public func test_rc2cfb6403_02():Unit{
        var exceptionFlag=1
        try{
            cfb64Decrypt(rc2de,expStr,originStr)
        }catch(e:Exception){
            if(e.toString().contains("Please set the key first.")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
}