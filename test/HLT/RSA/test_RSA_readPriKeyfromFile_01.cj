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
        public static func readPriKeyfromFile(f: String, password!: String = ""): RSAPrivateKey
        测试场景:秘钥文件有/无passwd,秘钥文件有无内容，读文件时输入/不输入passwd,从公/私钥文件读
    ***/
    public var fileName_Pri=DateTime.now().nanosecond.toString()+"Prikey.txt"
    public var fileName_Pri_passwd=DateTime.now().nanosecond.toString()+"PrikeyWiehPasswd.txt"
    public var fileName_Pub=DateTime.now().nanosecond.toString()+"Pubkey.txt"
    public var fileName_null=DateTime.now().nanosecond.toString()+"null.txt"
    public var exp_prikey=Array<UInt8>()
    public override func beforeAll(): Unit {
        var rsaPriKey=RSA.generateKey(1024)
        exp_prikey=rsaPriKey.getPrivateKey()
        rsaPriKey.writePriKeyToFile(fileName_Pri)
        rsaPriKey.writePriKeyToFile(fileName_Pri_passwd,enc:DES.desCbc,password:"mypasswd")
        rsaPriKey.writePubKeyToFile(fileName_Pub)
        rsaPriKey.free()
        File(fileName_null,OpenOption.Create(true))
    }
    @TestCase
    public func testRSA01ReadPriKeyfromFile01():Unit{
        var rsaPriKey=RSA.readPriKeyfromFile(fileName_Pri)
        var act_priKey=rsaPriKey.getPrivateKey()
        @Assert(act_priKey,exp_prikey)
    }

    @TestCase
    public func testRSA01ReadPriKeyfromFile02():Unit{
        var rsaPriKey=RSA.readPriKeyfromFile(fileName_Pub)
        var flag=1
        try{
            rsaPriKey.getPrivateKey()
        }catch(e:Exception){
            if(e.toString().contains("RSA private key acquisition failed")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    @TestCase
    public func testRSA01ReadPriKeyfromFile03():Unit{
        var rsaPriKey=RSA.readPriKeyfromFile(fileName_Pri,password:"mypasswd")
        var act_priKey=rsaPriKey.getPrivateKey()
        @Assert(act_priKey,exp_prikey)
    }
    @TestCase
    public func testRSA01ReadPriKeyfromFile04():Unit{
        var rsaPriKey=RSA.readPriKeyfromFile(fileName_Pri_passwd,password:"mypasswd")
        var act_priKey=rsaPriKey.getPrivateKey()
        @Assert(act_priKey,exp_prikey)
    }
    @TestCase
    public func testRSA01ReadPriKeyfromFile05():Unit{
        var rsaPriKey=RSA.readPriKeyfromFile(fileName_Pri_passwd,password:"mypasswd01")
        var flag=1
        try{
            rsaPriKey.getPrivateKey()
        }catch(e:Exception){
            if(e.toString().contains("RSA private key acquisition failed")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    @TestCase
    public func testRSA01ReadPriKeyfromFile06():Unit{
        var rsaPriKey=RSA.readPriKeyfromFile(fileName_null)
        var flag=1
        try{
            rsaPriKey.getPrivateKey()
        }catch(e:Exception){
            if(e.toString().contains("RSA private key acquisition failed")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    @TestCase
    public func testRSA01ReadPriKeyfromFile07():Unit{
        var fileName_not_exist=DateTime.now().nanosecond.toString()+"_not_exist.txt"
        var flag=1
        try{
            RSA.readPriKeyfromFile(fileName_not_exist)
        }catch(e:Exception){
            if(e.toString().contains("The file does not exist")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
}