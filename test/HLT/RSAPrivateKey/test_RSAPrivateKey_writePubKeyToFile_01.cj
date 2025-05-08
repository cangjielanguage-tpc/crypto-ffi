//3rd_party_lib:crypto-ffi/build/crypto_ffi
//3rd_party_lib_ohos:crypto_ffi/build/aarch64-linux-ohos/crypto_ffi
import stdx.encoding.hex.*
import crypto_ffi.rsacj.*
import std.math.*
import std.time.*
import std.fs.*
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
        @Assert(exists(fileName),false)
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
        @Assert(exists(fileName),true)
        rsaPriKey.writePubKeyToFile(fileName)
        var act_pubKey=RSA.readPubKeyfromFile(fileName).getPublicKey()
        @Assert(act_pubKey,exp_pubKey)
        rsaPriKey.free()
    }
}