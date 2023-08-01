//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from encoding import hex.*
from crypto4cj import rsacj.*
from crypto4cj import symmetrycj.*
from std import time.*
from std import fs.*
from std import math.*

@Test
public class TestRSA01{
    /***
        public static func readPubKeyfromFile(f: String): RSAPublicKey
        测试场景:秘钥文件有无内容,从公/私钥(有无密码)文件读,路径是否存在文件
    ***/

    @TestCase
    public func testRSA01ReadPubKeyfromFile01():Unit{
        var rsaPriKey=RSA.generateKey(1024)
        var fileName_Pri=DateTime.now().nanosecond.toString()+"Prikey.txt"
        rsaPriKey.writePriKeyToFile(fileName_Pri)
        var rsaPubKey=RSA.readPubKeyfromFile(fileName_Pri)
        var flag=1
        try{
            rsaPubKey.getPublicKey()
        }catch(e:Exception){
            if(e.toString().contains("RSA public key acquisition failed")){
                flag=0
            }
        }
        @Assert(flag,0)
        rsaPriKey.free()
    }

    @TestCase
    public func testRSA01ReadPubKeyfromFile02():Unit{
        var rsaPriKey=RSA.generateKey(1024)
        var fileName_Pub=DateTime.now().nanosecond.toString()+"Pubkey.txt"
        rsaPriKey.writePubKeyToFile(fileName_Pub)
        var exp_pubKey=rsaPriKey.getPublicKey()
        var rsaPubKey=RSA.readPubKeyfromFile(fileName_Pub)
        var act_pubKey=rsaPubKey.getPublicKey()
        @Assert(act_pubKey,exp_pubKey)
        rsaPriKey.free()
        rsaPubKey.free()
    }

    @TestCase
    public func testRSA01ReadPubKeyfromFile03():Unit{
        var fileName_null=DateTime.now().nanosecond.toString()+"null.txt"
        File(fileName_null,OpenOption.Create(true))
        var rsaPubKey=RSA.readPubKeyfromFile(fileName_null)
        var flag=1
        try{
            rsaPubKey.getPublicKey()
        }catch(e:Exception){
            if(e.toString().contains("RSA public key acquisition failed")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    @TestCase
    public func testRSA01ReadPubKeyfromFile04():Unit{
        var fileName_not_exist=DateTime.now().nanosecond.toString()+"_not_exist.txt"
        var flag=1
        try{
            RSA.readPubKeyfromFile(fileName_not_exist)
        }catch(e:Exception){
            if(e.toString().contains("The file does not exist")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
}