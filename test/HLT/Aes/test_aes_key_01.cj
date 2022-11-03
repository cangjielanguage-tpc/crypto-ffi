//3rd_party_lib:cryptocj/build/cryptocj
//dependence:commonAes.cj

from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from cryptocj import aescj.*
from cryptocj import utils.*
from encoding import hex.*
from encoding import base64.*

@Test
public class TestSetAesKey{
//******************public func aesSetDecryptKey(userKey: Array<UInt8>, bits: Int32, key: AESKEY): Int32*******************
//******************public func aesSetEncryptKey(inside: Array<UInt8>, outside: Array<UInt8>, key: AESKEY): Unit**********************
    //userKey.size=16/24/32 && bit=128/192/256
    @TestCase
    public func test_aesKey_01():Unit{
        var aes:AESKEY=AESKEY()
        var items=Array<(UInt8,Int32)>([(16,128),(24,192),(32,256)])
        for (item in items){
            var userKey=Array<UInt8>(Int64(item[0]),item:0)
            aesSetDecryptKey(userKey,item[1],aes)
        }      
    }
    //bit!=128/192/256
    @TestCase
    public func test_aesKey_02():Unit{
        var aes:AESKEY=AESKEY()
        var items=Array<(UInt8,Int32)>([(16,127),(24,191),(32,255)])
        var exceptionFlag=2
        for (item in items){
            exceptionFlag=1
            var userKey=Array<UInt8>(Int64(item[0]),item:0)
            try{
                aesSetDecryptKey(userKey,item[1],aes)
            }catch(e:CryptoException){
                if(e.toString().contains("The value of bits should be 128、192、256")){
                    exceptionFlag=0
                }
            }
            @Assert(exceptionFlag,0)
        }
    }
    //usekey.size!=16/24/32
    @TestCase
    public func test_aesKey_03():Unit{
        var aes:AESKEY=AESKEY()
        var items=Array<(UInt8,Int32)>([(17,128),(25,192),(33,256)])
        for (item in items){
            var userKey=Array<UInt8>(Int64(item[0]),item:0)
            aesSetDecryptKey(userKey,item[1],aes)
        }
    }
    //usekey.size!=0
    @TestCase
    public func test_aesKey_04():Unit{
        var aes:AESKEY=AESKEY()
        var items=Array<(UInt8,Int32)>([(0,128),(0,192),(0,256)])
        var exceptionFlag=2
        for (item in items){
            exceptionFlag=1
            var userKey=Array<UInt8>(Int64(item[0]),item:0)
            try{
                aesSetDecryptKey(userKey,item[1],aes)
            }catch(e:CryptoException){
                if(e.toString().contains("The userKey cannot be empty")){
                    exceptionFlag=0
                }
            }
            @Assert(exceptionFlag,0)
        }
    }
    //userKey.size=16/24/32 && bit=128/192/256
    @TestCase
    public func test_aesKey_05():Unit{
        var aes:AESKEY=AESKEY()
        var items=Array<(UInt8,Int32)>([(16,128),(24,192),(32,256)])
        for (item in items){
            var userKey=Array<UInt8>(Int64(item[0]),item:0)
            aesSetEncryptKey(userKey,item[1],aes)
        }
    }
    //bit!=128/192/256
    @TestCase
    public func test_aesKey_06():Unit{
        var aes:AESKEY=AESKEY()
        var items=Array<(UInt8,Int32)>([(16,127),(24,191),(32,255)])
        var exceptionFlag=2
        for (item in items){
            exceptionFlag=1
            var userKey=Array<UInt8>(Int64(item[0]),item:0)
            try{
                aesSetEncryptKey(userKey,item[1],aes)
            }catch(e:CryptoException){
                if(e.toString().contains("The value of bits should be 128、192、256")){
                    exceptionFlag=0
                }
            }
            @Assert(exceptionFlag,0)
        }
    }
    //usekey.size!=16/24/32
    @TestCase
    public func test_aesKey_07():Unit{
        var aes:AESKEY=AESKEY()
        var items=Array<(UInt8,Int32)>([(17,128),(25,192),(33,256)])
        for (item in items){
            var userKey=Array<UInt8>(Int64(item[0]),item:0)
            aesSetEncryptKey(userKey,item[1],aes)
        }
    }
    //usekey.size!=16/24/32
    @TestCase
    public func test_aesKey_08():Unit{
         var aes:AESKEY=AESKEY()
         var items=Array<(UInt8,Int32)>([(0,128),(0,192),(0,256)])
         var exceptionFlag=2
         for (item in items){
             exceptionFlag=1
             var userKey=Array<UInt8>(Int64(item[0]),item:0)
             try{
                 aesSetEncryptKey(userKey,item[1],aes)
             }catch(e:CryptoException){
                 if(e.toString().contains("The userKey cannot be empty")){
                     exceptionFlag=0
                 }
             }
             @Assert(exceptionFlag,0)
         }
    }
    //加密密钥长度为空
    @TestCase
    public func test_aesKey_09():Unit{
        keyStr=""
        var exceptionFlag=1
        try{
            setEncryptKeyAes(keyen,keyStr,Int32(128))
        }catch(e:CryptoException){
            if(e.toString().contains("The userKey cannot be empty")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }
    //解密密钥长度为空
    @TestCase
    public func test_aesKey_10():Unit{
        keyStr=""
        var exceptionFlag=1
        try{
            setDecryptKeyAes(keyde,keyStr,Int32(128))
        }catch(e:CryptoException){
            if(e.toString().contains("The userKey cannot be empty")){
                exceptionFlag=0
            }
        }
        @Assert(exceptionFlag,0)
    }

}