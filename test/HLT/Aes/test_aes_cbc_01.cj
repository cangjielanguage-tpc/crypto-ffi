//3rd_party_lib:cryptocj/build/cryptocj
//dependence:commonAes.cj

from std import unittest.*
from std import collection.*
from std import unittest.testmacro.*
from cryptocj import aescj.*
from cryptocj import utils.*
from encoding import hex.*
from encoding import base64.*

@Test
public class TestAesCbc01{
    var keyen = AESKEY()
    var keyde = AESKEY()
    var keyStr="1234567812345678"
    //初始化参数
    public override func beforeEach(): Unit{
        keyen = AESKEY()
        keyde = AESKEY()
        keyStr="1234567812345678"
    }
    //设加密密钥-加密-设解密密钥与加密密钥一致-解密
    @TestCase
    public func test_aesCbc01_01():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var ivec="0000000000000000"
        var expStr="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw="

        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var resultEn=cbcEn(keyen,inside, ivec,expStr)
        @Assert(resultEn,0)

        setDecryptKeyAes(keyde,keyStr,Int32(128))
        var resultDe=cbcDe(keyde,expStr, ivec,inside)
        @Assert(resultDe,0)
    }
    //要解密的数据未经过加密
    @TestCase
    public func test_aesCbc01_02():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var ivec="0000000000000000"
        var expStr="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw="

        setDecryptKeyAes(keyde,keyStr,Int32(128))
        var exceptionFlag=1
        try{
            var resultDe=cbcDe(keyde,inside,ivec,inside)
        }catch(e:IllegalArgumentException){
            if(e.toString().contains("Invalid utf8 byte sequence")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //设加密密钥-加密-设解密密钥与加密密钥不一致-解密
    @TestCase
    public func test_aesCbc01_03():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var ivec="0000000000000000"
        var expStr="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw="

        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var resultEn=cbcEn(keyen,inside, ivec,expStr)
        @Assert(resultEn,0)
        keyStr="8888888888888888"
        setDecryptKeyAes(keyde,keyStr,Int32(128))
        var exceptionFlag=1
        try{
            var resultDe=cbcDe(keyde,expStr, ivec,inside)
        }catch(e:IllegalArgumentException){
            if(e.toString().contains("Invalid utf8 byte sequence")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //数据加解密ivec不一致
    @TestCase
    public func test_aesCbc01_04():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var ivec="0000000000000000"
        var expStr="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw="

        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var resultEn=cbcEn(keyen,inside, ivec,expStr)
        @Assert(resultEn,0)

        setDecryptKeyAes(keyde,keyStr,Int32(128))
        ivec="8888888888888888"
        var resultDe=cbcDe(keyde,expStr, ivec,inside)
        @Assert(resultDe,1)
    }
    //ivec.size=17,加密
    @TestCase
    public func test_aesCbc01_05():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var ivec="00000000000000000"
        var expStr="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw="
        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var exceptionFlag=1
        try{
            var resultEn=cbcEn(keyen,inside, ivec,expStr)
        }catch(e:CryptoException){
            if(e.toString().contains("The length of ivec must be 16 bytes")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)

    }
    //ivec.size=17,解密
    @TestCase
    public func test_aesCbc01_06():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var ivec="0000000000000000"
        var expStr="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw="

        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var resultEn=cbcEn(keyen,inside, ivec,expStr)
        ivec="00000000000000000"
        setDecryptKeyAes(keyde,keyStr,Int32(128))
        var exceptionFlag=1
        try{
            var resultDe=cbcDe(keyde,expStr, ivec,inside)
        }catch(e:CryptoException){
            if(e.toString().contains("The length of ivec must be 16 bytes")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //ivec.size=0,加密
    @TestCase
    public func test_aesCbc01_07():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var ivec=""
        var expStr="WPbfi8FrnSFFwhge6XYVZst9PQrTbj12039jCKqM508="
        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var exceptionFlag=1
        try{
            var resultEn=cbcEn(keyen,inside, ivec,expStr)
        }catch(e:CryptoException){
            if(e.toString().contains("The length of ivec must be 16 bytes")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //ivec.size=0,解密
    @TestCase
    public func test_aesCbc01_08():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var ivec="0000000000000000"
        var expStr="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw="

        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var resultEn=cbcEn(keyen,inside, ivec,expStr)
        ivec=""
        setDecryptKeyAes(keyde,keyStr,Int32(128))
        var exceptionFlag=1
        try{
            var resultEn=cbcEn(keyen,inside, ivec,expStr)
        }catch(e:CryptoException){
            if(e.toString().contains("The length of ivec must be 16 bytes")){
                 exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //ivec.size=15,加密
    @TestCase
    public func test_aesCbc01_09():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var ivec="000000000000000"
        var expStr="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw="
        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var exceptionFlag=1
        try{
            var resultEn=cbcEn(keyen,inside, ivec,expStr)
        }catch(e:CryptoException){
            if(e.toString().contains("The length of ivec must be 16 bytes")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)

    }
    //ivec.size=15,解密
    @TestCase
    public func test_aesCbc01_10():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var ivec="0000000000000000"
        var expStr="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw="

        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var resultEn=cbcEn(keyen,inside, ivec,expStr)
        ivec="000000000000000"
        setDecryptKeyAes(keyde,keyStr,Int32(128))
        var exceptionFlag=1
        try{
            var resultDe=cbcDe(keyde,expStr, ivec,inside)
        }catch(e:CryptoException){
            if(e.toString().contains("The length of ivec must be 16 bytes")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //重复设置加密密码，最后一次生效
    @TestCase
    public func test_aesCbc01_11():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var ivec="0000000000000000"
        var expStr="9zTrlTudech9/XDJf0YxHr3slP1jZ7EOSLzLo2b+bEQ="

        setEncryptKeyAes(keyen,keyStr,Int32(128))
        keyStr="111111111111111"
        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var resultEn=cbcEn(keyen,inside, ivec,expStr)
        @Assert(resultEn,0)

        setDecryptKeyAes(keyde,keyStr,Int32(128))
        var resultDe=cbcDe(keyde,expStr, ivec,inside)
        @Assert(resultDe,0)
    }
    //重复设置解密密码，最后一次生效
    @TestCase
    public func test_aesCbc01_12():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var ivec="0000000000000000"
        var expStr="9zTrlTudech9/XDJf0YxHr3slP1jZ7EOSLzLo2b+bEQ="

        setEncryptKeyAes(keyen,keyStr,Int32(128))
        setDecryptKeyAes(keyde,keyStr,Int32(128))
        keyStr="111111111111111"
        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var resultEn=cbcEn(keyen,inside, ivec,expStr)
        @Assert(resultEn,0)

        setDecryptKeyAes(keyde,keyStr,Int32(128))
        var resultDe=cbcDe(keyde,expStr, ivec,inside)
        @Assert(resultDe,0)
    }
    //outside.size=0
    @TestCase
    public func test_aesCbc01_13():Unit{
        var key = AESKEY()
        setEncryptKeyAes(key,keyStr,Int32(128))
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var ivec="0000000000000000"
        var iv_en=ivec.toUtf8Array()
        var outside: Array<UInt8> = Array<UInt8>(0, item: 0)
        var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside.toUtf8Array(), Int64(AES_BLOCK_SIZE))
        var res: ArrayList<UInt8> = ArrayList<UInt8>()
        var exceptionFlag=1
        try{
            for( i in 0..data.size ) {
                aesCbcEncrypt(data[i], outside, key, iv_en, AES_ENCRYPT)
                res.appendAll(outside)
            }
        }catch(e:CryptoException){
            if(e.toString().contains("outside length is 16 byte")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //enc!=0 && enc!=1 && enc>0
    @TestCase
    public func test_aesCbc01_14():Unit{
        setEncryptKeyAes(keyen,keyStr,Int32(128))

        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var iv_en="0000000000000000".toUtf8Array()
        var expStr="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw="

        var outside: Array<UInt8> = Array<UInt8>(16, item: 0)
        var indata= arrayTo2Array(inside.toUtf8Array(), Int64(AES_BLOCK_SIZE))
        var res: ArrayList<UInt8> = ArrayList<UInt8>()
        for( i in 0..indata.size ) {
            aesCbcEncrypt(indata[i], outside, keyen, iv_en, 2)
            res.appendAll(outside)
        }
        var result=toBase64String(res.toArray())
        @Assert(result,expStr)
    }
    //enc!=0 && enc!=1 && enc<0
    @TestCase
    public func test_aesCbc01_15():Unit{
        setEncryptKeyAes(keyen,keyStr,Int32(128))

        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var iv_en="0000000000000000".toUtf8Array()
        var expStr="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw="

        var outside: Array<UInt8> = Array<UInt8>(16, item: 0)
        var indata = arrayTo2Array(inside.toUtf8Array(), Int64(AES_BLOCK_SIZE))
        var res: ArrayList<UInt8> = ArrayList<UInt8>()
        for( i in 0..indata.size ) {
            aesCbcEncrypt(indata[i], outside, keyen, iv_en, -2)
            res.appendAll(outside)
        }
        var result=toBase64String(res.toArray())
        @Assert(result,expStr)
    }
}