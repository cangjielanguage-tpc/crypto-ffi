//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from encoding import hex.*
from crypto4cj import rsacj.*
from std import math.*
@Test
public class TestRSA01{
    /***
        public static func setPrivateKey(key: Array<UInt8>): RSAPrivateKey
        测试场景:key为空/非空.合法/非法
    ***/

    @TestCase
    public func testRSA01SetPrivateKey01():Unit{
        var exp_key=Array<UInt8>([1,2,3,4,5,6])
        var flag=1
        try{
            RSA.setPrivateKey(exp_key)
        }catch(e:Exception){
            if(e.toString().contains("Illegal RSA private key")){
                flag=0
            }
        }
        @Assert(flag,0)
    }

    @TestCase
    public func testRSA01SetPrivateKey02():Unit{
        var exp_key=Array<UInt8>()
        var flag=1
        try{
            RSA.setPrivateKey(exp_key)
        }catch(e:Exception){
            if(e.toString().contains("Illegal RSA private key")){
                flag=0
            }
        }
        @Assert(flag,0)
    }

    @TestCase
    public func testRSA01SetPrivateKey03():Unit{
        var rsaPriKey=RSA.generateKey(1024)
        var exp_prikey=rsaPriKey.getPrivateKey()
        var act_rsaPriKey=RSA.setPrivateKey(exp_prikey)
        var act_priKey=act_rsaPriKey.getPrivateKey()
        @Assert(act_priKey,exp_prikey)
        rsaPriKey.free()
        act_rsaPriKey.free()
    }
}