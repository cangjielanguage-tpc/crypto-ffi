//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from encoding import hex.*
from crypto4cj import rsacj.*
from std import math.*
@Test
public class TestRSA01{
    /***
        public static func setPublicKey(key: Array<UInt8>): RSAPublicKey
        测试场景:key为空/非空
    ***/

    @TestCase
    public func testRSA01SetPublicKey01():Unit{
        var exp_key=Array<UInt8>([1,2,3,4,5,6])
        var flag=1
        try{
            RSA.setPublicKey(exp_key)
        }catch(e:Exception){
            if(e.toString().contains("Illegal RSA public key")){
                flag=0
            }
        }
        @Assert(flag,0)
    }

    @TestCase
    public func testRSA01SetPublicKey02():Unit{
        var exp_key=Array<UInt8>()
        var flag=1
        try{
            RSA.setPublicKey(exp_key)
        }catch(e:Exception){
            if(e.toString().contains("Illegal RSA public key")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    @TestCase
    public func testRSA01SetPublicKey03():Unit{
        var rsaPriKey=RSA.generateKey(1024)
        var exp_pubkey=rsaPriKey.getPublicKey()
        var act_rsaPubKey=RSA.setPublicKey(exp_pubkey)
        var act_pubKey=act_rsaPubKey.getPublicKey()
        @Assert(act_pubKey,exp_pubkey)
        rsaPriKey.free()
        act_rsaPubKey.free()
    }
}