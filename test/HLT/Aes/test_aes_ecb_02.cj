//3rd_party_lib:crypto4cj/build/crypto4cj
//dependence:commonAes.cj

import std.unittest.*
import std.collection.*
import std.unittest.testmacro.*
import crypto4cj.aescj.*
import crypto4cj.utils.*
import encoding.hex.*
import encoding.base64.*

@Test
public class TestAesEcb02{
    var keyen = AESKEY()
    var keyde = AESKEY()
    var keyStr="1234567812345678"
    //初始化参数
    public override func beforeEach(): Unit{
        keyen = AESKEY()
        keyde = AESKEY()
        keyStr="1234567812345678"
    }
    //未设置加密密钥
    @TestCase
    public func test_aesEcb02_01():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var expStr="faTgaUjBkOz2M2JVF8HnywEddm2/Jdhh69sv8o4kfIQ="
        var exceptionFlag=1
        try{
            ecbEn(keyen,inside,expStr)
        }catch(e:CryptoException){
            if(e.toString().contains("Please set the encrypto key first")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //未设置解密密钥
    @TestCase
    public func test_aesEcb02_02():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var expStr="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw="

        setEncryptKeyAes(keyen,keyStr,Int32(128))
        ecbEn(keyen,inside,expStr)
        var exceptionFlag=1
        try{
            ecbDe(keyde,expStr,inside)
        }catch(e:CryptoException){
            if(e.toString().contains("Please set the decrypto key first")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
}