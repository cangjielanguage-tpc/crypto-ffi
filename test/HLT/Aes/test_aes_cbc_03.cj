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
public class TestAesCbc03{
    var keyen = AESKEY()
    var keyde = AESKEY()
    var keyStr="1234567812345678"
    //初始化参数
    public override func beforeEach(): Unit{
        keyen = AESKEY()
        keyde = AESKEY()
        keyStr="1234567812345678"
    }
    //outside.size=0
    @TestCase
    public func test_aesCbc03_01():Unit{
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
    //enc!=0 && enc!=1
    @TestCase
    public func test_aesCbc03_02():Unit{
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
                aesCbcEncrypt(data[i], outside, key, iv_en, 2)
                res.appendAll(outside)
            }
        }catch(e:CryptoException){
            if(e.toString().contains("outside length is 16 byte")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
        var inside ="skfhafahglkahglahglkahgalgfssffe"
        var ivec="0000000000000000"
        var expStr="PnOERWwc1DLUmgYVxKo7OXVpuTRSL9MfPQwQWrpmYNw="
        setEncryptKeyAes(keyen,keyStr,Int32(128))

        var resultEn=cbcEn(keyen,inside, ivec,expStr)
    }
}