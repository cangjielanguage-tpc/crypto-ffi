//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from encoding import hex.*
from crypto4cj import rsacj.*
from std import math.*
@Test
public class TestRSA01{
    /***
        public static func generateKey(bits: Int32): RSAPrivateKey
        public func getSize(): Int32
        测试场景:合法/非法
    ***/

    @TestCase
    public func testRSA01GenerateKey01():Unit{
        var rsaPriKey=RSA.generateKey(1024)
        @Assert(rsaPriKey.getSize(),Int32(128))
        rsaPriKey.free()
    }
    @TestCase
    public func testRSA01GenerateKey02():Unit{
        var flag=1
        try{
            RSA.generateKey(Int32.Max)
        }catch(e:Exception){
            if(e.toString().contains("Bits are too long")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
    @TestCase
    public func testRSA01GenerateKey03():Unit{
        var flag=1
        try{
            RSA.generateKey(Int32.Min)
        }catch(e:Exception){
            if(e.toString().contains("Low security level")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
}