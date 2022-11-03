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
public class TestAesEcb01{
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
    public func test_aesEcb01_01():Unit{
        setEncryptKeyAes(keyen,keyStr,Int32(128))

        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var expStr="faTgaUjBkOz2M2JVF8HnywEddm2/Jdhh69sv8o4kfIQ="
        var resultEn=ecbEn(keyen,inside,expStr)
        @Assert(resultEn,0)

        setDecryptKeyAes(keyde,keyStr,Int32(128))
        var resultDe=ecbDe(keyde,expStr,inside)
        @Assert(resultDe,0)
    }
    //要解密的数据未经过加密
    @TestCase
    public func test_aesEcb01_02():Unit{
        var keystr="1234567812345678".toUtf8Array()

        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var expStr="faTgaUjBkOz2M2JVF8HnywEddm2/Jdhh69sv8o4kfIQ="

        setDecryptKeyAes(keyde,keyStr,Int32(128))
        var resultDe=ecbDe(keyde,inside,inside)
        @Assert(resultDe,1)
    }
    //设加密密钥-加密-设解密密钥与加密密钥不一致-解密
    @TestCase
    public func test_aesEcb01_03():Unit{

        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var expStr="faTgaUjBkOz2M2JVF8HnywEddm2/Jdhh69sv8o4kfIQ="

        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var resultEn=ecbEn(keyen,inside,expStr)
        @Assert(resultEn,0)
        keyStr="0000000000000000"
        setDecryptKeyAes(keyde,keyStr,Int32(128))
        var resultDe=ecbDe(keyde,expStr,inside)
        @Assert(resultDe,1)
    }
    //重复设置加密密码，最后一次生效
    @TestCase
    public func test_aesEcb01_04():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var expStr="faTgaUjBkOz2M2JVF8HnywEddm2/Jdhh69sv8o4kfIQ="

        setEncryptKeyAes(keyen,keyStr,Int32(128))
        keyStr="0000000000000000"
        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var resultEn=ecbEn(keyen,inside,expStr)
        @Assert(resultEn,1)
    }
    //重复设置解密密码，最后一次生效
    @TestCase
    public func test_aesEcb01_05():Unit{
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var expStr="faTgaUjBkOz2M2JVF8HnywEddm2/Jdhh69sv8o4kfIQ="

        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var resultEn=ecbEn(keyen,inside,expStr)
        @Assert(resultEn,0)

        setDecryptKeyAes(keyde,keyStr,Int32(128))
        keyStr="0000000000000000"
        setDecryptKeyAes(keyde,keyStr,Int32(128))
        var resultDe=ecbDe(keyde,expStr,inside)
        @Assert(resultDe,1)
    }
}