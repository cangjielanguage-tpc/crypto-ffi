//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from encoding import hex.*
from crypto4cj import rsacj.*
from std import math.*
from std import time.*
from std import fs.*
@Test
public class TestRSAPrivateKey01{
    /***
        public func writePubKeyToFile(f: String): Unit
        测试场景:file存在是/否
    ***/

    @TestCase
    public func testRSAPrivateKey01WritePriKeyToFile01():Unit{
        var rsaPriKey=RSA.generateKey(1024)
        var exp_pubKey=rsaPriKey.getPublicKey()
        var fileName=DateTime.now().nanosecond.toString()+"Pubkey.txt"
        @Assert(File.exists(fileName),false)
        rsaPriKey.writePubKeyToFile(fileName)
        var act_pubKey=RSA.readPubKeyfromFile(fileName).getPublicKey()
        @Assert(act_pubKey,exp_pubKey)
        rsaPriKey.free()
    }
    @TestCase
    public func testRSAPrivateKey01WritePriKeyToFile02():Unit{
        var rsaPriKey=RSA.generateKey(1024)
        var exp_pubKey=rsaPriKey.getPublicKey()
        var fileName=DateTime.now().nanosecond.toString()+"Pubkey.txt"
        rsaPriKey.writePubKeyToFile(fileName)
        @Assert(File.exists(fileName),true)
        rsaPriKey.writePubKeyToFile(fileName)
        var act_pubKey=RSA.readPubKeyfromFile(fileName).getPublicKey()
        @Assert(act_pubKey,exp_pubKey)
        rsaPriKey.free()
    }
}