//3rd_party_lib:crypto4cj/build/crypto4cj
//3rd_party_lib_ohos:crypto4cj/build/aarch64-linux-ohos/crypto4cj
from encoding import hex.*
from crypto4cj import rsacj.*
from std import math.*
@Test
public class TestRSA01{
    /***
        public static func setKey(n: Array<UInt8>,e: Array<UInt8>,d: Array<UInt8>,p: Array<UInt8>,q: Array<UInt8>,dmp: Array<UInt8>,dmq: Array<UInt8>,iqmp: Array<UInt8>): RSAPrivateKey
        测试场景:不合法-数组为空
    ***/
    public var n=Array<UInt8>()
    public var e=Array<UInt8>()
    public var d=Array<UInt8>()
    public var p=Array<UInt8>()
    public var q=Array<UInt8>()
    public var dmp=Array<UInt8>()
    public var dmq=Array<UInt8>()
    public var iqmp=Array<UInt8>()
    @TestCase
    public func testRSA01SetKey01():Unit{
        var flag=1
        try{
            RSA.setKey(n,e,d,p,q,dmp,dmq,iqmp)
        }catch(e:Exception){
            if(e.toString().contains("Illegal RSA key")){
                flag=0
            }
        }
        @Assert(flag,0)
    }
}