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
public class TestAesEcb03{
    var keyen = AESKEY()
    var keyde = AESKEY()
    var keyStr="1234567812345678"
    //初始化参数
    public override func beforeEach(): Unit{
        keyen = AESKEY()
        keyde = AESKEY()
        keyStr="1234567812345678"
    }
    //enc !=0 && enc !=1
    @TestCase
    public func test_aesEcb03_01():Unit{
        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var inside ="skfhafahglkahglahglkahgalgfssffe".toUtf8Array()
        var indata: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
        var expStr="faTgaUjBkOz2M2JVF8HnywEddm2/Jdhh69sv8o4kfIQ="
        var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
        var res: ArrayList<UInt8> = ArrayList<UInt8>()
        for( i in 0..indata.size ) {
            aesEcbEncrypt(indata[i], outside, keyen, 2)
            res.appendAll(outside)
        }
        var str_en=toBase64String(res.toArray())
        @Assert(str_en,str_en)
    }
    //outside.size=0
    @TestCase
    public func test_aesEcb03_02():Unit{
        setEncryptKeyAes(keyen,keyStr,Int32(128))
        var inside ="skfhafahglkahglahglkahgalgfssffe".toUtf8Array()
        var indata: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
        var expStr="faTgaUjBkOz2M2JVF8HnywEddm2/Jdhh69sv8o4kfIQ="
        var outside: Array<UInt8> = Array<UInt8>(0, item: 0)
        var res: ArrayList<UInt8> = ArrayList<UInt8>()
        var exceptionFlag=1
        try{
            for( i in 0..indata.size ) {
                aesEcbEncrypt(indata[i], outside, keyen, 2)
                res.appendAll(outside)
            }
            var str_en=toBase64String(res.toArray())
            @Assert(str_en,str_en)
        }catch(e:CryptoException){
            if(e.toString().contains("outside length is 16 byte")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
}