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
/**************public func rc2EcbEncrypt(inside: Array<UInt8>, out: Array<UInt8>, key: RC2KEY, enc: Int32): Unit***********/
@Test
public class TestRC2Ofb6401{
    var rc2en=RC2KEY()
    var rc2de=RC2KEY()
    //原始字符串
    var originStr="34fsdfsdfdsadasdasda3434"
    //加密后字符串
    var expStr="330c5e4b5c5e4b5c665c4b595c594b5c614b5c590b0c0b0c"
    var keyen="34fsdfsdf"   //密钥字段
    var keyde="34fsdfsdf"   //密钥字段
    var bits:Int32=1024   //密钥位数
    //初始化参数
    public override func beforeEach(): Unit{
        rc2en=RC2KEY()
        rc2de=RC2KEY()
        keyen="34fsdfsdf"
        keyde="34fsdf34343sdf"
        //keyde="34fsdf34343sdf"
        bits=1024
        setRC2Key(rc2en,keyen,bits)
        setRC2Key(rc2de,keyde,bits)
        originStr="34fsdfsdfdsadasdasda3434"
        expStr="0ba68e5d13af0a27538d6077eb1e3918a0f637f587b95fb7"
    }
    //加解密秘钥不一致
    @TestCase
    public func test_rc2ofb6403_01():Unit{
        var testResult=ofb64Encrypt(rc2en,originStr,expStr)
        @Assert(testResult,0)
        var exceptionFlag=1
        try{
            ofb64Decrypt(rc2de,expStr,originStr)
        }catch(e:IllegalArgumentException){
            if(e.toString().contains("Invalid unicode scalar value.")){
                println(e.toString())
                exceptionFlag=0
            }else{
                println(e.toString())
                exceptionFlag=2
            }
        }
        @Assert(exceptionFlag,0)
    }
}