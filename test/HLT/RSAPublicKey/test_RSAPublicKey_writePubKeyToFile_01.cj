//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from encoding import hex.*
from crypto4cj import rsacj.*
from std import math.*
from std import time.*
from std import fs.*
@Test
public class TestRSAPublicKey01{
    /***
        public func writePubKeyToFile(f: String): Unit
        测试场景:file存在是/否
    ***/

    @TestCase
    public func testRSAPublicKey01WritePubKeyToFile01():Unit{
        var rsaPriKey=RSA.generateKey(1024)
        var pubKey_arr=rsaPriKey.getPublicKey()
        var pubKey=RSA.setPublicKey(pubKey_arr)
        var fileName=DateTime.now().nanosecond.toString()+"Pubkey.txt"
        pubKey.writePubKeyToFile(fileName)
        var fileinfo_pubkey=FileInfo(fileName)
        @Assert(fileinfo_pubkey.length>0,true)
        var act_pubkey=RSA.readPubKeyfromFile(fileName).getPublicKey()
        @Assert(pubKey_arr,act_pubkey)
    }
    @TestCase
    public func testRSAPublicKey01WritePubKeyToFile02():Unit{
        var rsaPriKey=RSA.generateKey(1024)
        var pubKey_arr=rsaPriKey.getPublicKey()
        var pubKey=RSA.setPublicKey(pubKey_arr)
        var fileName=DateTime.now().nanosecond.toString()+"Pubkey.txt"
        pubKey.writePubKeyToFile(fileName)
        pubKey.writePubKeyToFile(fileName)
        var fileinfo_pubkey=FileInfo(fileName)
        @Assert(fileinfo_pubkey.length>0,true)
        var act_pubkey=RSA.readPubKeyfromFile(fileName).getPublicKey()
        @Assert(pubKey_arr,act_pubkey)
    }
}